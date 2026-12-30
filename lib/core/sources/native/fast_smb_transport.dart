// ignore_for_file: implementation_imports

import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:smb_connect/src/connect/common/common_server_message_block.dart';
import 'package:smb_connect/src/connect/common/common_server_message_block_request.dart';
import 'package:smb_connect/src/connect/common/common_server_message_block_response.dart';
import 'package:smb_connect/src/connect/common/request.dart' as smb_req;
import 'package:smb_connect/src/connect/common/smb_negotiation.dart';
import 'package:smb_connect/src/connect/common/smb_negotiation_response.dart';
import 'package:smb_connect/src/connect/impl/smb1/com/smb_com_negotiate.dart';
import 'package:smb_connect/src/connect/impl/smb2/nego/smb2_negotiate_request.dart';
import 'package:smb_connect/src/connect/impl/smb2/nego/smb2_negotiate_response.dart';
import 'package:smb_connect/src/connect/impl/smb2/server_message_block2.dart';
import 'package:smb_connect/src/connect/impl/smb2/server_message_block2_request.dart';
import 'package:smb_connect/src/connect/impl/smb2/server_message_block2_response.dart';
import 'package:smb_connect/src/connect/impl/smb2/smb2_constants.dart';
import 'package:smb_connect/src/connect/smb_transport.dart';
import 'package:smb_connect/src/crypto/crypto.dart';
import 'package:smb_connect/src/dialect_version.dart';
import 'package:smb_connect/src/exceptions.dart';
import 'package:smb_connect/src/smb/nt_status.dart';
import 'package:smb_connect/src/smb/request_param.dart';
import 'package:smb_connect/src/smb_constants.dart';
import 'package:smb_connect/src/utils/bytes.dart';
import 'package:smb_connect/src/utils/encdec.dart';
import 'package:smb_connect/src/utils/extensions.dart';

/// High-throughput, race-free SMB2 [SmbTransport] replacement.
///
/// Fixes three severe bottlenecks in `smb_connect` 0.0.9's stock `SmbTransport`:
/// 1. Replaces `SocketReader2`'s 1 ms `Future.delayed` polling + re-entrant
///    `onListenReader()` coroutine race (which corrupted `_sbuf` on fragmented
///    TCP reads and caused repeated 3-second `TimeoutException` stalls) with a
///    single event-driven frame reader loop.
/// 2. Copies socket chunks via `Uint8List.setRange` (native `memcpy`) instead of
///    byte-by-byte Dart loops.
/// 3. Removes per-socket `sendrecvMutex` serialization across network RTTs so
///    large-MTU SMB2 requests can be pipelined cleanly.
///
/// If a legacy server only negotiates SMB1, cleanly delegates to the stock
/// [SmbTransport] implementation.
class FastSmbTransport extends SmbTransport {
  FastSmbTransport(
    super.config,
    super.host, [
    super.port = 0,
    super.signingEnforced = false,
  ]) : _requestedPort = port;

  final int _requestedPort;
  int _fastMidCounter = 0;
  int _fastNextMidCounter = 2;
  final Map<int, CompleteResponse> _pending = {};

  bool _fastSmb2 = false;
  bool _delegateToStock = false;
  bool _closed = false;
  Socket? _fastSocket;
  _ByteStreamReader? _reader;
  SmbNegotiationResponse? _fastNegotiated;
  Uint8List _fastPreauthHash = Uint8List(64);
  final Uint8List _txScratch = Uint8List(4096);
  Future<void>? _recvLoopFuture;

  @override
  SmbNegotiationResponse? getNegotiatedResponse() {
    if (_delegateToStock) return super.getNegotiatedResponse();
    return _fastNegotiated;
  }

  @override
  bool isSMB2() {
    if (_delegateToStock) return super.isSMB2();
    if (config.forceSmb1) return false;
    return _fastSmb2;
  }

  @override
  Future<bool> ensureConnected() async {
    if (_delegateToStock) return super.ensureConnected();
    if (_fastNegotiated != null) return true;
    if (_closed) return false;

    final port = _requestedPort > 0 ? _requestedPort : SmbConstants.DEFAULT_PORT;
    if (port == 139) {
      _delegateToStock = true;
      return super.ensureConnected();
    }

    final socket = await Socket.connect(
      host,
      port,
      timeout: Duration(milliseconds: config.connTimeout),
    );
    try {
      socket.setOption(SocketOption.tcpNoDelay, true);
    } catch (_) {}

    _fastSocket = socket;
    _reader = _ByteStreamReader(socket);

    unawaited(
      socket.done.then((_) {
        _failAllPending(SmbIOException('SMB socket disconnected'));
        onDisconnect?.call(this);
      }, onError: (Object e) {
        _failAllPending(e);
        onDisconnect?.call(this);
      }),
    );

    try {
      final nego = await _fastNegotiate(socket, _reader!);
      if (!nego.response.isValid(nego.request)) {
        throw SmbException('This client is not compatible with the server.');
      }
      _fastNegotiated = nego.response;
      if (nego.response
              .getSelectedDialect()
              ?.atLeast(DialectVersion.SMB311) ==
          true) {
        _fastPreauthHash = _calcPreauthHash(
          nego.requestBuffer!,
          _fastPreauthHash,
          nego.response as Smb2NegotiateResponse,
        );
        _fastPreauthHash = _calcPreauthHash(
          nego.responseBuffer!,
          _fastPreauthHash,
          nego.response as Smb2NegotiateResponse,
        );
      }
      _recvLoopFuture = _runRecvLoop();
      return true;
    } on _LegacySmb1FallbackException {
      await _closeFastSocketOnly();
      _delegateToStock = true;
      return super.ensureConnected();
    } catch (_) {
      await close();
      rethrow;
    }
  }

  Future<SmbNegotiation> _fastNegotiate(
    Socket socket,
    _ByteStreamReader reader,
  ) async {
    final comNeg = SmbComNegotiate(config, isSigningEnforced());
    await _writeNegotiate(socket, comNeg, true);
    final frame = await _readNegotiateFrame(reader);

    if (!_isSmb2Magic(frame)) {
      if (config.minimumVersion.isSMB2()) {
        throw SmbConnectException('Server does not support SMB2');
      }
      throw const _LegacySmb1FallbackException();
    }

    _fastSmb2 = true;
    final firstResp = Smb2NegotiateResponse(config);
    firstResp.decode(frame, 0);
    firstResp.setReceived();

    if (firstResp.dialectRevision == Smb2Constants.SMB2_DIALECT_ANY) {
      return _fastNegotiate2(socket, reader, firstResp);
    }
    if (firstResp.dialectRevision != Smb2Constants.SMB2_DIALECT_0202) {
      throw SmbConnectException(
        'Server returned invalid dialect version in multi protocol negotiation',
      );
    }
    return SmbNegotiation(
      Smb2NegotiateRequest(
        config,
        isSigningEnforced()
            ? Smb2Constants.SMB2_NEGOTIATE_SIGNING_REQUIRED
            : Smb2Constants.SMB2_NEGOTIATE_SIGNING_ENABLED,
      ),
      firstResp,
      null,
      null,
    );
  }

  Future<SmbNegotiation> _fastNegotiate2(
    Socket socket,
    _ByteStreamReader reader,
    Smb2NegotiateResponse? first,
  ) async {
    var securityMode = Smb2Constants.SMB2_NEGOTIATE_SIGNING_ENABLED;
    if (isSigningEnforced() || (first != null && first.isSigningRequired())) {
      securityMode = Smb2Constants.SMB2_NEGOTIATE_SIGNING_REQUIRED |
          Smb2Constants.SMB2_NEGOTIATE_SIGNING_ENABLED;
    }

    final smb2neg = Smb2NegotiateRequest(config, securityMode);
    if (config.maximumVersion.atLeast(DialectVersion.SMB210)) {
      smb2neg.capabilities |= Smb2Constants.SMB2_GLOBAL_CAP_LARGE_MTU;
    }
    smb2neg.setRequestCredits(511);

    final reqPayload = await _writeNegotiate(socket, smb2neg, first != null);
    final doPreauth = config.maximumVersion.atLeast(DialectVersion.SMB311);
    final respFrame = await _readNegotiateFrame(reader);
    if (!_isSmb2Magic(respFrame)) {
      throw SmbIOException('Expected SMB2 negotiate response');
    }

    final resp = smb2neg.initResponse(config);
    final respLen = resp.decode(respFrame, 0);
    resp.setReceived();

    return SmbNegotiation(
      smb2neg,
      resp,
      doPreauth ? reqPayload : null,
      doPreauth ? Uint8List.sublistView(respFrame, 0, respLen) : null,
    );
  }

  Future<Uint8List> _writeNegotiate(
    Socket socket,
    CommonServerMessageBlockRequest req,
    bool setMid,
  ) async {
    if (setMid) {
      _assignFastKey(req);
    } else {
      req.setMid(0);
      _fastMidCounter = 1;
    }
    final buf = Uint8List(1024);
    final n = req.encode(buf, 4);
    _writeNbssHeader(buf, n);
    socket.add(Uint8List.sublistView(buf, 0, 4 + n));
    await socket.flush();
    return Uint8List.sublistView(buf, 4, 4 + n);
  }

  Future<Uint8List> _readNegotiateFrame(_ByteStreamReader reader) async {
    final timeout = Duration(milliseconds: config.soTimeout);
    while (true) {
      final hdr = await reader.readExact(4).timeout(timeout);
      if (hdr == null) {
        throw SmbIOException('Transport closed during SMB negotiate');
      }
      if (hdr[0] == 0x85) continue;
      final size =
          ((hdr[1] & 0xFF) << 16) | ((hdr[2] & 0xFF) << 8) | (hdr[3] & 0xFF);
      if (size < 33 || size > config.maximumBufferSize) {
        throw SmbIOException('Invalid SMB negotiate payload size: $size');
      }
      final payload = await reader.readExact(size).timeout(timeout);
      if (payload == null) {
        throw SmbIOException('EOF during SMB negotiate payload');
      }
      // `Smb2NegotiateResponse.readBytesWireFormat` checks
      // `hdrStart + securityBufferOffset + securityBufferLength < buffer.length`
      // with strict `<`, so provide 1 trailing padding byte just like `_sbuf`.
      final padded = Uint8List(size + 1);
      padded.setRange(0, size, payload);
      return padded;
    }
  }

  bool _isSmb2Magic(Uint8List payload) {
    return payload.length >= Smb2Constants.SMB2_HEADER_LENGTH &&
        payload[0] == 0xFE &&
        payload[1] == Bytes.S_Byte &&
        payload[2] == Bytes.M_Byte &&
        payload[3] == Bytes.B_Byte;
  }

  Future<void> _runRecvLoop() async {
    final reader = _reader;
    if (reader == null) return;
    try {
      while (!_closed) {
        final hdr = await reader.readExact(4);
        if (hdr == null) break;
        if (hdr[0] == 0x85) continue; // NetBIOS session keep-alive

        final totalSize =
            ((hdr[1] & 0xFF) << 16) | ((hdr[2] & 0xFF) << 8) | (hdr[3] & 0xFF);
        if (totalSize < Smb2Constants.SMB2_HEADER_LENGTH + 1 ||
            totalSize > config.maximumBufferSize) {
          throw SmbIOException('Invalid SMB2 payload size: $totalSize');
        }

        final pkt = await reader.readExact(totalSize);
        if (pkt == null) break;
        if (!_isSmb2Magic(pkt)) {
          throw SmbIOException('Invalid SMB2 header magic');
        }

        final mid = Encdec.decUint64LE(pkt, 24);
        final entry = _pending[mid];
        if (entry == null) {
          continue;
        }

        try {
          _decodeSmb2Packet(pkt, entry.response);
          final resp = entry.response;
          final isAsyncPending = resp is ServerMessageBlock2Response &&
              resp.async &&
              resp.getStatus() == NtStatus.NT_STATUS_PENDING;
          if (!isAsyncPending) {
            _pending.remove(mid);
            resp.setReceived();
            if (!entry.completer.isCompleted) {
              entry.completer.complete(resp);
            }
          }
        } catch (e, st) {
          _pending.remove(mid);
          if (!entry.completer.isCompleted) {
            entry.completer.completeError(e, st);
          }
        }
      }
      _failAllPending(SmbIOException('SMB socket closed'));
    } catch (e, st) {
      _failAllPending(e, st);
    }
  }

  void _decodeSmb2Packet(
    Uint8List pkt,
    CommonServerMessageBlockResponse response,
  ) {
    var remaining = pkt.length;
    var offset = 0;
    var nextCommand = Encdec.decUint32LE(pkt, 20);
    final maxBuf = config.maximumBufferSize;
    final firstSize = nextCommand != 0 ? nextCommand : remaining;
    if (firstSize > maxBuf) {
      throw SmbIOException(
        'Message size $firstSize exceeds maximum buffer size $maxBuf',
      );
    }

    var cur = response as ServerMessageBlock2Response?;
    if (cur == null) return;

    cur.setReadSize(firstSize);
    var decoded = cur.decode(pkt, offset);
    if (decoded > firstSize) {
      throw SmbIOException('Decoded $decoded > $firstSize: $cur');
    }
    offset += firstSize;
    remaining -= firstSize;

    while (remaining > 0 && nextCommand != 0) {
      cur = cur?.getNextResponse() as ServerMessageBlock2Response?;
      if (cur == null) break;
      nextCommand = Encdec.decUint32LE(pkt, offset + 20);
      final rl = nextCommand != 0 ? nextCommand : remaining;
      if (rl > maxBuf) {
        throw SmbIOException(
          'Compound message size $rl exceeds maximum buffer size $maxBuf',
        );
      }
      cur.setReadSize(rl);
      decoded = cur.decode(pkt, offset, compound: true);
      if (decoded > rl) {
        throw SmbIOException('Compound decoded $decoded > $rl: $cur');
      }
      offset += rl;
      remaining -= rl;
    }
  }

  int _assignFastKey(CommonServerMessageBlockRequest request) {
    final m = _fastMidCounter++;
    request.setMid(m);
    return m;
  }

  @override
  Future<T> sendrecv<T extends CommonServerMessageBlockResponse>(
    CommonServerMessageBlockRequest request, {
    CommonServerMessageBlockResponse? response,
    Set<RequestParam>? params,
  }) async {
    if (_delegateToStock) {
      return super.sendrecv<T>(
        request,
        response: response,
        params: params,
      );
    }
    final socket = _fastSocket;
    if (_closed || socket == null) {
      throw SmbIOException('SMB transport is closed');
    }

    late final CommonServerMessageBlockResponse resp;
    if (response == null) {
      if (request is smb_req.Request) {
        resp = request.initResponse(config);
      } else {
        resp = request.getResponse()!;
      }
    } else {
      resp = response;
      resp.setCommand(request.getCommand());
    }
    resp.reset();
    _fastNegotiated?.setupRequest(request);

    if (params?.contains(RequestParam.RETAIN_PAYLOAD) == true) {
      resp.setRetainPayload();
    }

    final timeoutMs = getResponseTimeout(request);
    final noRetry = params?.contains(RequestParam.NO_RETRY) == true;
    final attempts = noRetry ? 1 : 3;

    for (var attempt = 0; attempt < attempts; attempt++) {
      if (_closed) {
        throw SmbIOException('SMB transport is closed');
      }
      final mid = _sendSmb2Request(socket, request, resp);
      final completer = _pending[mid]!.completer;
      try {
        final result = await completer.future.timeout(
          Duration(milliseconds: timeoutMs),
        );
        return result as T;
      } on TimeoutException {
        _pending.remove(mid);
        if (attempt + 1 >= attempts) {
          throw SmbException('SMB2 request timeout ($request)');
        }
      }
    }
    throw SmbException('SmbTransport failed to send request: $request');
  }

  int _sendSmb2Request(
    Socket socket,
    CommonServerMessageBlockRequest request,
    CommonServerMessageBlockResponse response,
  ) {
    CommonServerMessageBlockRequest? chain = request;
    while (chain != null) {
      if (chain.getMid() == 0) {
        final int charge =
            (chain is ServerMessageBlock2Request && chain.creditCharge > 1)
                ? chain.creditCharge
                : 1;
        chain.setMid(_fastNextMidCounter);
        _fastNextMidCounter += charge;
      }
      chain = chain.getNext();
    }

    if (request.getCreditCost() == 0) {
      request.setRequestCredits(32);
    } else if (request is ServerMessageBlock2Request && request.credit < 32) {
      request.credit = 32;
    }

    final smb = request as CommonServerMessageBlock;
    final workBuf = config.maximumBufferSize <= _txScratch.length
        ? _txScratch
        : (smb is ServerMessageBlock2 && smb.command == Smb2Constants.SMB2_WRITE
            ? Uint8List(config.maximumBufferSize)
            : _txScratch);
    workBuf.fillRange(0, min(workBuf.length, 512), 0);
    final payloadLen = smb.encode(workBuf, 4);
    final frameLen = 4 + payloadLen;
    final frame = Uint8List(frameLen);
    frame.setRange(4, frameLen, workBuf, 4);
    _writeNbssHeader(frame, payloadLen);

    final mid = request.getMid();
    final completer = Completer<CommonServerMessageBlockResponse>();
    _pending[mid] = (response: response, completer: completer);
    socket.add(frame);
    return mid;
  }

  void _writeNbssHeader(Uint8List frame, int payloadLen) {
    frame[0] = 0x00;
    frame[1] = (payloadLen >> 16) & 0xFF;
    frame[2] = (payloadLen >> 8) & 0xFF;
    frame[3] = payloadLen & 0xFF;
  }

  Uint8List _calcPreauthHash(
    Uint8List input,
    Uint8List oldHash,
    Smb2NegotiateResponse resp,
  ) {
    final dgst = Crypto.getSHA512();
    dgst.updateBuff(oldHash);
    dgst.update(input, 0, input.length);
    return dgst.digest();
  }

  void _failAllPending(Object error, [StackTrace? st]) {
    if (_pending.isEmpty) return;
    final entries = _pending.values.toList(growable: false);
    _pending.clear();
    for (final entry in entries) {
      if (!entry.completer.isCompleted) {
        entry.completer.completeError(error, st);
      }
    }
  }

  Future<void> _closeFastSocketOnly() async {
    await _reader?.close();
    _reader = null;
    final socket = _fastSocket;
    _fastSocket = null;
    if (socket != null) {
      try {
        socket.destroy();
      } catch (_) {}
    }
  }

  @override
  Future close() async {
    if (_delegateToStock) {
      return super.close();
    }
    if (_closed) return;
    _closed = true;
    _failAllPending(SmbIOException('SMB transport closed'));
    await _closeFastSocketOnly();
    final loop = _recvLoopFuture;
    _recvLoopFuture = null;
    if (loop != null) {
      await loop.catchError((_) {});
    }
  }

  @override
  Future<bool> disconnect(bool hard, [bool inUse = true]) async {
    if (_delegateToStock) {
      return super.disconnect(hard, inUse);
    }
    await close();
    return true;
  }
}

class _LegacySmb1FallbackException implements Exception {
  const _LegacySmb1FallbackException();
}

/// Zero-polling, `setRange`-based TCP byte-stream reader.
class _ByteStreamReader {
  _ByteStreamReader(Socket socket) {
    _sub = socket.listen(
      (Uint8List chunk) {
        if (chunk.isEmpty) return;
        _chunks.addLast(chunk);
        _available += chunk.length;
        _wake();
      },
      onError: (Object error, StackTrace st) {
        _error = error;
        _eof = true;
        _wake();
      },
      onDone: () {
        _eof = true;
        _wake();
      },
    );
  }

  late final StreamSubscription<Uint8List> _sub;
  final ListQueue<Uint8List> _chunks = ListQueue<Uint8List>();
  int _headOffset = 0;
  int _available = 0;
  bool _eof = false;
  Object? _error;
  Completer<void>? _waiter;

  void _wake() {
    final w = _waiter;
    if (w != null && !w.isCompleted) {
      _waiter = null;
      w.complete();
    }
  }

  Future<Uint8List?> readExact(int length) async {
    if (length == 0) return Uint8List(0);
    while (_available < length) {
      if (_error != null) throw _error!;
      if (_eof) return null;
      final c = Completer<void>();
      _waiter = c;
      await c.future;
    }

    // Fast path: the whole requested frame sits inside the head chunk.
    final head = _chunks.first;
    final headAvail = head.length - _headOffset;
    if (headAvail >= length) {
      final out = Uint8List(length);
      out.setRange(0, length, head, _headOffset);
      _headOffset += length;
      _available -= length;
      if (_headOffset == head.length) {
        _chunks.removeFirst();
        _headOffset = 0;
      }
      return out;
    }

    // Multi-chunk assembly using native memcpy (`setRange`).
    final out = Uint8List(length);
    var dstOffset = 0;
    var remaining = length;
    while (remaining > 0) {
      final chunk = _chunks.first;
      final avail = chunk.length - _headOffset;
      final take = min(avail, remaining);
      out.setRange(dstOffset, dstOffset + take, chunk, _headOffset);
      dstOffset += take;
      remaining -= take;
      _headOffset += take;
      _available -= take;
      if (_headOffset == chunk.length) {
        _chunks.removeFirst();
        _headOffset = 0;
      }
    }
    return out;
  }

  Future<void> close() async {
    _eof = true;
    _wake();
    await _sub.cancel();
  }
}
