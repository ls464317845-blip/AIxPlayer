import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// Standard ONC-RPC program & version numbers.
abstract final class NfsRpcConstants {
  static const int rpcVersion = 2;
  static const int msgCall = 0;
  static const int msgReply = 1;
  static const int replyAccepted = 0;
  static const int acceptSuccess = 0;
  static const int acceptProgUnavail = 1;
  static const int acceptProgMismatch = 2;
  static const int acceptProcUnavail = 3;
  static const int acceptGarbageArgs = 4;

  static const int authNone = 0;
  static const int authSys = 1;

  static const int protoTcp = 6;

  static const int portmapProg = 100000;
  static const int portmapVers = 2;
  static const int portmapGetPort = 3;
  static const int defaultPortmapPort = 111;

  static const int mountProg = 100005;
  static const int mountVers = 3;
  static const int mountProcMnt = 1;
  static const int mountProcUmnt = 3;
  static const int mountProcExport = 5;

  static const int nfsProg = 100003;
  static const int nfsVers = 3;
  static const int defaultNfsPort = 2049;

  static const int nfsProcGetAttr = 1;
  static const int nfsProcLookup = 3;
  static const int nfsProcRead = 6;
  static const int nfsProcWrite = 7;
  static const int nfsProcCreate = 8;
  static const int nfsProcMkdir = 9;
  static const int nfsProcRemove = 12;
  static const int nfsProcRename = 14;
  static const int nfsProcReaddir = 16;
  static const int nfsProcReaddirPlus = 17;
  static const int nfsProcCommit = 21;

  // NFS3 WRITE3args stable_how values
  static const int nfsWriteUnstable = 0;
  static const int nfsWriteDataSync = 1;
  static const int nfsWriteFileSync = 2;

  // NFS3 CREATE3args createmode3 values
  static const int nfsCreateUnchecked = 0;
  static const int nfsCreateGuarded = 1;

  // NFS3 file types (ftype3)
  static const int ftypeReg = 1;
  static const int ftypeDir = 2;
  static const int ftypeLnk = 5;

  // NFS3 status codes (nfsstat3)
  static const int nfsOk = 0;
  static const int nfsErrPerm = 1;
  static const int nfsErrNoEnt = 2;
  static const int nfsErrIo = 5;
  static const int nfsErrAcces = 13;
  static const int nfsErrExist = 17;
  static const int nfsErrNotDir = 20;
  static const int nfsErrIsDir = 21;
  static const int nfsErrRofs = 30;
  static const int nfsErrNotEmpty = 66;
  static const int nfsErrStale = 70;
  static const int nfsErrNotSupp = 10004;
}

/// Maps numeric NFSv3 status codes to standard symbolic names.
String nfsStatusName(int code) {
  switch (code) {
    case NfsRpcConstants.nfsOk:
      return 'NFS3_OK';
    case NfsRpcConstants.nfsErrPerm:
      return 'NFS3ERR_PERM';
    case NfsRpcConstants.nfsErrNoEnt:
      return 'NFS3ERR_NOENT';
    case NfsRpcConstants.nfsErrIo:
      return 'NFS3ERR_IO';
    case NfsRpcConstants.nfsErrAcces:
      return 'NFS3ERR_ACCES';
    case NfsRpcConstants.nfsErrExist:
      return 'NFS3ERR_EXIST';
    case NfsRpcConstants.nfsErrNotDir:
      return 'NFS3ERR_NOTDIR';
    case NfsRpcConstants.nfsErrIsDir:
      return 'NFS3ERR_ISDIR';
    case NfsRpcConstants.nfsErrRofs:
      return 'NFS3ERR_ROFS';
    case NfsRpcConstants.nfsErrNotEmpty:
      return 'NFS3ERR_NOTEMPTY';
    case NfsRpcConstants.nfsErrStale:
      return 'NFS3ERR_STALE';
    case NfsRpcConstants.nfsErrNotSupp:
      return 'NFS3ERR_NOTSUPP';
    default:
      return 'NFS3ERR_$code';
  }
}

/// Maps numeric MOUNT v3 status codes to symbolic names.
String mountStatusName(int code) {
  switch (code) {
    case 0:
      return 'MNT3_OK';
    case 1:
      return 'MOUNT_ERR_PERM';
    case 2:
      return 'MOUNT_ERR_NOENT';
    case 5:
      return 'MOUNT_ERR_IO';
    case 13:
      return 'MOUNT_ERR_ACCES';
    case 20:
      return 'MOUNT_ERR_NOTDIR';
    case 22:
      return 'MOUNT_ERR_INVAL';
    default:
      return 'MOUNT_ERR_$code';
  }
}

/// Structured exception raised by [NfsV3Client] operations.
class NfsException implements Exception {
  const NfsException(this.message, {this.statusCode, this.operation});

  final String message;
  final int? statusCode;
  final String? operation;

  @override
  String toString() {
    final op = operation == null ? '' : '[$operation] ';
    return 'NfsException: $op$message';
  }
}

/// Minimal XDR (RFC 4506) binary writer.
class XdrWriter {
  final BytesBuilder _builder = BytesBuilder(copy: false);

  void writeUint32(int value) {
    final bd = ByteData(4)..setUint32(0, value & 0xFFFFFFFF);
    _builder.add(bd.buffer.asUint8List());
  }

  void writeInt32(int value) {
    final bd = ByteData(4)..setInt32(0, value);
    _builder.add(bd.buffer.asUint8List());
  }

  void writeUint64(int value) {
    final bd = ByteData(8)..setUint64(0, value);
    _builder.add(bd.buffer.asUint8List());
  }

  void writeBool(bool value) => writeUint32(value ? 1 : 0);

  void writeFixedOpaque(Uint8List bytes) {
    _builder.add(bytes);
    final pad = (4 - (bytes.length % 4)) % 4;
    if (pad > 0) _builder.add(Uint8List(pad));
  }

  void writeOpaque(Uint8List bytes) {
    writeUint32(bytes.length);
    writeFixedOpaque(bytes);
  }

  void writeString(String value) {
    writeOpaque(Uint8List.fromList(utf8.encode(value)));
  }

  Uint8List toBytes() => _builder.toBytes();
}

/// Minimal XDR (RFC 4506) binary reader.
class XdrReader {
  XdrReader(this._bytes);

  final Uint8List _bytes;
  int _offset = 0;

  int get offset => _offset;
  int get remaining => _bytes.length - _offset;

  void _ensure(int count) {
    if (_offset + count > _bytes.length) {
      throw const FormatException('XDR buffer underflow');
    }
  }

  int readUint32() {
    _ensure(4);
    final v = ByteData.sublistView(_bytes, _offset, _offset + 4).getUint32(0);
    _offset += 4;
    return v;
  }

  int readUint64() {
    _ensure(8);
    final v = ByteData.sublistView(_bytes, _offset, _offset + 8).getUint64(0);
    _offset += 8;
    return v;
  }

  bool readBool() => readUint32() != 0;

  Uint8List readFixedOpaque(int length) {
    _ensure(length);
    final out = Uint8List.fromList(_bytes.sublist(_offset, _offset + length));
    _offset += length;
    final pad = (4 - (length % 4)) % 4;
    if (pad > 0) {
      _ensure(pad);
      _offset += pad;
    }
    return out;
  }

  Uint8List readOpaque() {
    final len = readUint32();
    return readFixedOpaque(len);
  }

  String readString() => utf8.decode(readOpaque(), allowMalformed: true);
}

/// Builds an RFC 5531 ONC-RPC TCP record-marking frame.
Uint8List wrapRpcRecordMark(Uint8List payload, {bool lastFragment = true}) {
  final header = ByteData(4);
  final marker = (lastFragment ? 0x80000000 : 0) | (payload.length & 0x7FFFFFFF);
  header.setUint32(0, marker);
  final out = Uint8List(4 + payload.length);
  out.setRange(0, 4, header.buffer.asUint8List());
  out.setRange(4, out.length, payload);
  return out;
}

/// Incrementally reassembles RFC 5531 record-marked TCP fragments into full
/// ONC-RPC messages.
class RpcRecordDecoder {
  final BytesBuilder _streamBuf = BytesBuilder(copy: false);
  final BytesBuilder _msgBuf = BytesBuilder(copy: false);

  /// Feeds raw TCP bytes and returns zero or more complete RPC messages.
  List<Uint8List> addChunk(Uint8List chunk) {
    _streamBuf.add(chunk);
    var data = _streamBuf.takeBytes();
    final completed = <Uint8List>[];
    var pos = 0;
    while (data.length - pos >= 4) {
      final header = ByteData.sublistView(data, pos, pos + 4).getUint32(0);
      final isLast = (header & 0x80000000) != 0;
      final fragLen = header & 0x7FFFFFFF;
      if (data.length - pos - 4 < fragLen) {
        break;
      }
      pos += 4;
      if (fragLen > 0) {
        _msgBuf.add(Uint8List.sublistView(data, pos, pos + fragLen));
      }
      pos += fragLen;
      if (isLast) {
        completed.add(_msgBuf.takeBytes());
      }
    }
    if (pos < data.length) {
      _streamBuf.add(Uint8List.sublistView(data, pos));
    }
    return completed;
  }
}

/// Optional `AUTH_SYS` credentials for NFSv3 calls.
class NfsAuthCredentials {
  const NfsAuthCredentials({this.uid, this.gid, this.machineName = 'aixplayer'});

  final int? uid;
  final int? gid;
  final String machineName;

  bool get isSys => uid != null || gid != null;

  void writeTo(XdrWriter writer) {
    if (!isSys) {
      writer.writeUint32(NfsRpcConstants.authNone);
      writer.writeOpaque(Uint8List(0));
      return;
    }
    final body = XdrWriter()
      ..writeUint32(DateTime.now().millisecondsSinceEpoch & 0xFFFFFFFF)
      ..writeString(machineName)
      ..writeUint32(uid ?? 0)
      ..writeUint32(gid ?? 0)
      ..writeUint32(0); // auxiliary gids count
    writer.writeUint32(NfsRpcConstants.authSys);
    writer.writeOpaque(body.toBytes());
  }
}

/// Parsed NFSv3 file attributes (`fattr3`).
class NfsFileAttr {
  const NfsFileAttr({
    required this.type,
    required this.mode,
    required this.size,
    required this.mtimeMillis,
  });

  final int type;
  final int mode;
  final int size;
  final int mtimeMillis;

  bool get isDirectory => type == NfsRpcConstants.ftypeDir;
  bool get isFile => type == NfsRpcConstants.ftypeReg;
  bool get isSymlink => type == NfsRpcConstants.ftypeLnk;

  static NfsFileAttr decode(XdrReader r) {
    final type = r.readUint32();
    final mode = r.readUint32();
    r.readUint32(); // nlink
    r.readUint32(); // uid
    r.readUint32(); // gid
    final size = r.readUint64();
    r.readUint64(); // used
    r.readUint32(); // rdev specdata1
    r.readUint32(); // rdev specdata2
    r.readUint64(); // fsid
    r.readUint64(); // fileid
    r.readUint32(); // atime.seconds
    r.readUint32(); // atime.nseconds
    final mtimeSec = r.readUint32();
    final mtimeNsec = r.readUint32();
    r.readUint32(); // ctime.seconds
    r.readUint32(); // ctime.nseconds
    return NfsFileAttr(
      type: type,
      mode: mode,
      size: size,
      mtimeMillis: mtimeSec * 1000 + (mtimeNsec ~/ 1000000),
    );
  }
}

/// Directory entry returned by NFSv3 `READDIRPLUS` / `READDIR`.
class NfsDirEntry {
  const NfsDirEntry({
    required this.name,
    required this.fileHandle,
    required this.attr,
  });

  final String name;
  final Uint8List? fileHandle;
  final NfsFileAttr? attr;
}

/// Result of an NFSv3 `READ` procedure.
class NfsReadResult {
  const NfsReadResult({required this.data, required this.eof});

  final Uint8List data;
  final bool eof;
}

/// Lightweight TCP ONC-RPC connection with concurrent `xid` multiplexing.
class _RpcConnection {
  _RpcConnection._(this._socket) {
    _sub = _socket.listen(
      (chunk) {
        try {
          final messages = _decoder.addChunk(chunk);
          for (final msg in messages) {
            if (msg.length < 4) continue;
            final xid = ByteData.sublistView(msg, 0, 4).getUint32(0);
            final completer = _pending.remove(xid);
            if (completer != null && !completer.isCompleted) {
              completer.complete(msg);
            }
          }
        } catch (e) {
          _failAll(e);
        }
      },
      onError: (Object e) => _failAll(e),
      onDone: () => _failAll(const NfsException('RPC 连接已断开')),
      cancelOnError: true,
    );
  }

  final Socket _socket;
  final RpcRecordDecoder _decoder = RpcRecordDecoder();
  final Map<int, Completer<Uint8List>> _pending = {};
  StreamSubscription<Uint8List>? _sub;
  int _nextXid = 1;
  bool _closed = false;

  bool get isClosed => _closed;

  static Future<_RpcConnection> connect(
    String host,
    int port, {
    Duration timeout = const Duration(seconds: 8),
  }) async {
    final socket = await Socket.connect(host, port, timeout: timeout);
    try {
      socket.setOption(SocketOption.tcpNoDelay, true);
    } catch (_) {}
    return _RpcConnection._(socket);
  }

  void _failAll(Object error) {
    if (_closed) return;
    _closed = true;
    final items = List<Completer<Uint8List>>.of(_pending.values);
    _pending.clear();
    for (final c in items) {
      if (!c.isCompleted) c.completeError(error);
    }
  }

  Future<XdrReader> call({
    required int prog,
    required int vers,
    required int proc,
    required NfsAuthCredentials auth,
    Uint8List? args,
    Duration timeout = const Duration(seconds: 15),
  }) async {
    if (_closed) {
      throw const NfsException('RPC 连接已关闭');
    }
    final xid = _nextXid++;
    final writer = XdrWriter()
      ..writeUint32(xid)
      ..writeUint32(NfsRpcConstants.msgCall)
      ..writeUint32(NfsRpcConstants.rpcVersion)
      ..writeUint32(prog)
      ..writeUint32(vers)
      ..writeUint32(proc);
    auth.writeTo(writer);
    // Verifier: AUTH_NONE
    writer.writeUint32(NfsRpcConstants.authNone);
    writer.writeOpaque(Uint8List(0));
    if (args != null && args.isNotEmpty) {
      final framed = writer.toBytes();
      final payload = Uint8List(framed.length + args.length);
      payload.setRange(0, framed.length, framed);
      payload.setRange(framed.length, payload.length, args);
      return _sendAndDecode(xid, payload, timeout);
    }
    return _sendAndDecode(xid, writer.toBytes(), timeout);
  }

  Future<XdrReader> _sendAndDecode(
    int xid,
    Uint8List payload,
    Duration timeout,
  ) async {
    final completer = Completer<Uint8List>();
    _pending[xid] = completer;
    try {
      _socket.add(wrapRpcRecordMark(payload));
      final replyBytes = await completer.future.timeout(timeout);
      final r = XdrReader(replyBytes);
      r.readUint32(); // xid
      final msgType = r.readUint32();
      if (msgType != NfsRpcConstants.msgReply) {
        throw const NfsException('RPC 响应类型异常');
      }
      final replyStat = r.readUint32();
      if (replyStat != NfsRpcConstants.replyAccepted) {
        final rejectStat = r.readUint32();
        throw NfsException('RPC 请求被服务器拒绝 (reject_stat=$rejectStat)');
      }
      // Skip verifier
      r.readUint32(); // verf flavor
      r.readOpaque(); // verf body
      final acceptStat = r.readUint32();
      if (acceptStat != NfsRpcConstants.acceptSuccess) {
        final label = switch (acceptStat) {
          NfsRpcConstants.acceptProgUnavail => 'PROG_UNAVAIL',
          NfsRpcConstants.acceptProgMismatch => 'PROG_MISMATCH',
          NfsRpcConstants.acceptProcUnavail => 'PROC_UNAVAIL',
          NfsRpcConstants.acceptGarbageArgs => 'GARBAGE_ARGS',
          _ => 'ACCEPT_ERR_$acceptStat',
        };
        throw NfsException('RPC 调用失败 ($label)');
      }
      return r;
    } on TimeoutException {
      _pending.remove(xid);
      throw const NfsException('RPC 请求超时');
    } catch (e) {
      _pending.remove(xid);
      rethrow;
    }
  }

  Future<void> close() async {
    _failAll(const NfsException('RPC 连接已关闭'));
    await _sub?.cancel();
    await _socket.close().catchError((_) {});
    _socket.destroy();
  }
}

/// Pure-Dart NFSv3 client over TCP supporting `EXPORT`, `MNT`, `GETATTR`,
/// `LOOKUP`, `READDIRPLUS`/`READDIR`, `READ`, `MKDIR`, `REMOVE`, and `RENAME`.
class NfsV3Client {
  NfsV3Client({
    required this.host,
    this.nfsPort = NfsRpcConstants.defaultNfsPort,
    this.portmapPort = NfsRpcConstants.defaultPortmapPort,
    this.mountPort,
    this.auth = const NfsAuthCredentials(),
  });

  final String host;
  final int nfsPort;
  final int portmapPort;
  final int? mountPort;
  final NfsAuthCredentials auth;

  _RpcConnection? _nfsConn;
  _RpcConnection? _mountConn;
  int? _resolvedMountPort;
  Uint8List? _mountedRootFh;
  String? _mountedExportPath;
  bool _supportsReaddirPlus = true;

  Uint8List? get rootFileHandle => _mountedRootFh;

  Future<int> _queryPortmap(int prog, int vers) async {
    final conn = await _RpcConnection.connect(host, portmapPort);
    try {
      final args = XdrWriter()
        ..writeUint32(prog)
        ..writeUint32(vers)
        ..writeUint32(NfsRpcConstants.protoTcp)
        ..writeUint32(0);
      final r = await conn.call(
        prog: NfsRpcConstants.portmapProg,
        vers: NfsRpcConstants.portmapVers,
        proc: NfsRpcConstants.portmapGetPort,
        auth: const NfsAuthCredentials(),
        args: args.toBytes(),
      );
      return r.readUint32();
    } finally {
      await conn.close();
    }
  }

  Future<int> _ensureMountPort() async {
    if (mountPort != null && mountPort! > 0) return mountPort!;
    if (_resolvedMountPort != null && _resolvedMountPort! > 0) {
      return _resolvedMountPort!;
    }
    final port = await _queryPortmap(
      NfsRpcConstants.mountProg,
      NfsRpcConstants.mountVers,
    );
    if (port <= 0) {
      throw const NfsException(
        'NFS 服务器未注册 MOUNT v3 服务 (PROG_UNAVAIL)',
        operation: 'portmap',
      );
    }
    _resolvedMountPort = port;
    return port;
  }

  Future<_RpcConnection> _ensureMountConn() async {
    if (_mountConn != null && !_mountConn!.isClosed) return _mountConn!;
    final port = await _ensureMountPort();
    _mountConn = await _RpcConnection.connect(host, port);
    return _mountConn!;
  }

  Future<_RpcConnection> _ensureNfsConn() async {
    if (_nfsConn != null && !_nfsConn!.isClosed) return _nfsConn!;
    var targetPort = nfsPort > 0 ? nfsPort : NfsRpcConstants.defaultNfsPort;
    if (mountPort == null && nfsPort == NfsRpcConstants.defaultNfsPort) {
      try {
        final queried = await _queryPortmap(
          NfsRpcConstants.nfsProg,
          NfsRpcConstants.nfsVers,
        );
        if (queried > 0) targetPort = queried;
      } catch (_) {}
    }
    _nfsConn = await _RpcConnection.connect(host, targetPort);
    return _nfsConn!;
  }

  /// Enumerates visible NFS export paths via `MOUNT3 EXPORT`.
  Future<List<String>> listExports() async {
    final conn = await _ensureMountConn();
    final r = await conn.call(
      prog: NfsRpcConstants.mountProg,
      vers: NfsRpcConstants.mountVers,
      proc: NfsRpcConstants.mountProcExport,
      auth: auth,
    );
    final exports = <String>{};
    while (r.readBool()) {
      final path = r.readString().trim();
      // Skip groups linked list
      while (r.readBool()) {
        r.readString();
      }
      if (path.isNotEmpty) {
        exports.add(path);
      }
    }
    final sorted = exports.toList()..sort();
    return sorted;
  }

  /// Mounts [exportPath] via `MOUNT3 MNT` and caches the root file handle.
  Future<Uint8List> mount(String exportPath) async {
    final normalized = _normalizeExportPath(exportPath);
    final conn = await _ensureMountConn();
    final args = XdrWriter()..writeString(normalized);
    final r = await conn.call(
      prog: NfsRpcConstants.mountProg,
      vers: NfsRpcConstants.mountVers,
      proc: NfsRpcConstants.mountProcMnt,
      auth: auth,
      args: args.toBytes(),
    );
    final status = r.readUint32();
    if (status != 0) {
      throw NfsException(
        '${mountStatusName(status)} ($normalized)',
        statusCode: status,
        operation: 'MNT',
      );
    }
    final fh = r.readOpaque();
    _mountedRootFh = fh;
    _mountedExportPath = normalized;
    return fh;
  }

  String _normalizeExportPath(String raw) {
    final trimmed = raw.trim().replaceAll('\\', '/');
    if (trimmed.isEmpty || trimmed == '/') return '/';
    final withLeading = trimmed.startsWith('/') ? trimmed : '/$trimmed';
    return withLeading.length > 1 && withLeading.endsWith('/')
        ? withLeading.substring(0, withLeading.length - 1)
        : withLeading;
  }

  void _skipPostOpAttr(XdrReader r) {
    if (r.readBool()) NfsFileAttr.decode(r);
  }

  NfsFileAttr? _readPostOpAttr(XdrReader r) {
    return r.readBool() ? NfsFileAttr.decode(r) : null;
  }

  void _skipWccData(XdrReader r) {
    if (r.readBool()) {
      r.readUint64(); // size
      r.readUint32(); // mtime.sec
      r.readUint32(); // mtime.nsec
      r.readUint32(); // ctime.sec
      r.readUint32(); // ctime.nsec
    }
    _skipPostOpAttr(r);
  }

  Future<NfsFileAttr> getAttr(Uint8List fileHandle) async {
    final conn = await _ensureNfsConn();
    final args = XdrWriter()..writeOpaque(fileHandle);
    final r = await conn.call(
      prog: NfsRpcConstants.nfsProg,
      vers: NfsRpcConstants.nfsVers,
      proc: NfsRpcConstants.nfsProcGetAttr,
      auth: auth,
      args: args.toBytes(),
    );
    final status = r.readUint32();
    if (status != NfsRpcConstants.nfsOk) {
      throw NfsException(
        nfsStatusName(status),
        statusCode: status,
        operation: 'GETATTR',
      );
    }
    return NfsFileAttr.decode(r);
  }

  Future<({Uint8List fileHandle, NfsFileAttr? attr})> lookup(
    Uint8List dirHandle,
    String name,
  ) async {
    final conn = await _ensureNfsConn();
    final args = XdrWriter()
      ..writeOpaque(dirHandle)
      ..writeString(name);
    final r = await conn.call(
      prog: NfsRpcConstants.nfsProg,
      vers: NfsRpcConstants.nfsVers,
      proc: NfsRpcConstants.nfsProcLookup,
      auth: auth,
      args: args.toBytes(),
    );
    final status = r.readUint32();
    if (status != NfsRpcConstants.nfsOk) {
      throw NfsException(
        '${nfsStatusName(status)} ($name)',
        statusCode: status,
        operation: 'LOOKUP',
      );
    }
    final fh = r.readOpaque();
    final objAttr = _readPostOpAttr(r);
    _skipPostOpAttr(r); // dir attr
    return (fileHandle: fh, attr: objAttr);
  }

  /// Resolves a slash-delimited relative path starting from [rootHandle].
  Future<({Uint8List fileHandle, NfsFileAttr? attr})> resolvePath(
    Uint8List rootHandle,
    String relativePath,
  ) async {
    final segments = relativePath
        .replaceAll('\\', '/')
        .split('/')
        .where((s) => s.isNotEmpty)
        .toList();
    var currentFh = rootHandle;
    NfsFileAttr? currentAttr;
    for (final seg in segments) {
      final res = await lookup(currentFh, seg);
      currentFh = res.fileHandle;
      currentAttr = res.attr;
    }
    return (fileHandle: currentFh, attr: currentAttr);
  }

  /// Lists entries in [dirHandle] using `READDIRPLUS` (falling back to
  /// `READDIR` + `LOOKUP` when the server returns `NFS3ERR_NOTSUPP`).
  Future<List<NfsDirEntry>> listDir(Uint8List dirHandle) async {
    if (_supportsReaddirPlus) {
      try {
        return await _listDirPlus(dirHandle);
      } on NfsException catch (e) {
        if (e.statusCode != NfsRpcConstants.nfsErrNotSupp) rethrow;
        _supportsReaddirPlus = false;
      }
    }
    return _listDirBasic(dirHandle);
  }

  Future<List<NfsDirEntry>> _listDirPlus(Uint8List dirHandle) async {
    final conn = await _ensureNfsConn();
    final results = <NfsDirEntry>[];
    var cookie = 0;
    var verf = Uint8List(8);
    var eof = false;
    var pages = 0;

    while (!eof && pages < 512) {
      pages++;
      final args = XdrWriter()
        ..writeOpaque(dirHandle)
        ..writeUint64(cookie)
        ..writeFixedOpaque(verf)
        ..writeUint32(8192)
        ..writeUint32(65536);
      final r = await conn.call(
        prog: NfsRpcConstants.nfsProg,
        vers: NfsRpcConstants.nfsVers,
        proc: NfsRpcConstants.nfsProcReaddirPlus,
        auth: auth,
        args: args.toBytes(),
      );
      final status = r.readUint32();
      if (status != NfsRpcConstants.nfsOk) {
        throw NfsException(
          nfsStatusName(status),
          statusCode: status,
          operation: 'READDIRPLUS',
        );
      }
      _skipPostOpAttr(r);
      verf = r.readFixedOpaque(8);
      var gotAny = false;
      while (r.readBool()) {
        gotAny = true;
        r.readUint64(); // fileid
        final name = r.readString();
        cookie = r.readUint64();
        final attr = _readPostOpAttr(r);
        final fh = r.readBool() ? r.readOpaque() : null;
        if (name == '.' || name == '..') continue;
        results.add(NfsDirEntry(name: name, fileHandle: fh, attr: attr));
      }
      eof = r.readBool();
      if (!gotAny) break;
    }
    return results;
  }

  Future<List<NfsDirEntry>> _listDirBasic(Uint8List dirHandle) async {
    final conn = await _ensureNfsConn();
    final names = <String>[];
    var cookie = 0;
    var verf = Uint8List(8);
    var eof = false;
    var pages = 0;

    while (!eof && pages < 512) {
      pages++;
      final args = XdrWriter()
        ..writeOpaque(dirHandle)
        ..writeUint64(cookie)
        ..writeFixedOpaque(verf)
        ..writeUint32(32768);
      final r = await conn.call(
        prog: NfsRpcConstants.nfsProg,
        vers: NfsRpcConstants.nfsVers,
        proc: NfsRpcConstants.nfsProcReaddir,
        auth: auth,
        args: args.toBytes(),
      );
      final status = r.readUint32();
      if (status != NfsRpcConstants.nfsOk) {
        throw NfsException(
          nfsStatusName(status),
          statusCode: status,
          operation: 'READDIR',
        );
      }
      _skipPostOpAttr(r);
      verf = r.readFixedOpaque(8);
      var gotAny = false;
      while (r.readBool()) {
        gotAny = true;
        r.readUint64(); // fileid
        final name = r.readString();
        cookie = r.readUint64();
        if (name != '.' && name != '..') names.add(name);
      }
      eof = r.readBool();
      if (!gotAny) break;
    }

    final results = <NfsDirEntry>[];
    for (final name in names) {
      try {
        final looked = await lookup(dirHandle, name);
        results.add(
          NfsDirEntry(
            name: name,
            fileHandle: looked.fileHandle,
            attr: looked.attr,
          ),
        );
      } catch (_) {}
    }
    return results;
  }

  /// Reads up to [count] bytes from [fileHandle] starting at [offset].
  Future<NfsReadResult> read(
    Uint8List fileHandle,
    int offset,
    int count,
  ) async {
    final conn = await _ensureNfsConn();
    final args = XdrWriter()
      ..writeOpaque(fileHandle)
      ..writeUint64(offset)
      ..writeUint32(count);
    final r = await conn.call(
      prog: NfsRpcConstants.nfsProg,
      vers: NfsRpcConstants.nfsVers,
      proc: NfsRpcConstants.nfsProcRead,
      auth: auth,
      args: args.toBytes(),
    );
    final status = r.readUint32();
    if (status != NfsRpcConstants.nfsOk) {
      throw NfsException(
        nfsStatusName(status),
        statusCode: status,
        operation: 'READ',
      );
    }
    _skipPostOpAttr(r);
    r.readUint32(); // returned count
    final eof = r.readBool();
    final data = r.readOpaque();
    return NfsReadResult(data: data, eof: eof);
  }

  /// Creates or truncates a regular file named [name] inside [parentDirHandle].
  Future<Uint8List> createFile(
    Uint8List parentDirHandle,
    String name, {
    int mode = 0x1A4, // 0644
    bool guarded = false,
  }) async {
    final conn = await _ensureNfsConn();
    final args = XdrWriter()
      ..writeOpaque(parentDirHandle)
      ..writeString(name)
      ..writeUint32(
        guarded
            ? NfsRpcConstants.nfsCreateGuarded
            : NfsRpcConstants.nfsCreateUnchecked,
      )
      // sattr3: set mode & size=0
      ..writeBool(true)
      ..writeUint32(mode)
      ..writeBool(false) // uid
      ..writeBool(false) // gid
      ..writeBool(true) // size
      ..writeUint64(0)
      ..writeUint32(0) // atime DONT_CHANGE
      ..writeUint32(0); // mtime DONT_CHANGE
    final r = await conn.call(
      prog: NfsRpcConstants.nfsProg,
      vers: NfsRpcConstants.nfsVers,
      proc: NfsRpcConstants.nfsProcCreate,
      auth: auth,
      args: args.toBytes(),
    );
    final status = r.readUint32();
    if (status != NfsRpcConstants.nfsOk) {
      throw NfsException(
        '${nfsStatusName(status)} ($name)',
        statusCode: status,
        operation: 'CREATE',
      );
    }
    final fh = r.readBool() ? r.readOpaque() : null;
    _skipPostOpAttr(r);
    _skipWccData(r);
    if (fh != null) return fh;
    final looked = await lookup(parentDirHandle, name);
    return looked.fileHandle;
  }

  /// Writes [data] to [fileHandle] at [offset] and returns bytes written and
  /// server commit stability level.
  Future<({int count, int committed})> write(
    Uint8List fileHandle,
    int offset,
    Uint8List data, {
    int stable = NfsRpcConstants.nfsWriteUnstable,
  }) async {
    final conn = await _ensureNfsConn();
    final args = XdrWriter()
      ..writeOpaque(fileHandle)
      ..writeUint64(offset)
      ..writeUint32(data.length)
      ..writeUint32(stable)
      ..writeOpaque(data);
    final r = await conn.call(
      prog: NfsRpcConstants.nfsProg,
      vers: NfsRpcConstants.nfsVers,
      proc: NfsRpcConstants.nfsProcWrite,
      auth: auth,
      args: args.toBytes(),
      timeout: const Duration(seconds: 30),
    );
    final status = r.readUint32();
    if (status != NfsRpcConstants.nfsOk) {
      throw NfsException(
        nfsStatusName(status),
        statusCode: status,
        operation: 'WRITE',
      );
    }
    _skipWccData(r);
    final count = r.readUint32();
    final committed = r.readUint32();
    r.readFixedOpaque(8); // writeverf3
    return (count: count, committed: committed);
  }

  /// Flushes previously `UNSTABLE` writes for [fileHandle] to stable storage.
  Future<void> commit(
    Uint8List fileHandle, {
    int offset = 0,
    int count = 0,
  }) async {
    final conn = await _ensureNfsConn();
    final args = XdrWriter()
      ..writeOpaque(fileHandle)
      ..writeUint64(offset)
      ..writeUint32(count);
    final r = await conn.call(
      prog: NfsRpcConstants.nfsProg,
      vers: NfsRpcConstants.nfsVers,
      proc: NfsRpcConstants.nfsProcCommit,
      auth: auth,
      args: args.toBytes(),
      timeout: const Duration(seconds: 30),
    );
    final status = r.readUint32();
    if (status != NfsRpcConstants.nfsOk) {
      throw NfsException(
        nfsStatusName(status),
        statusCode: status,
        operation: 'COMMIT',
      );
    }
    _skipWccData(r);
    r.readFixedOpaque(8); // writeverf3
  }

  /// Creates a directory named [name] inside [parentDirHandle].
  Future<Uint8List> mkdir(
    Uint8List parentDirHandle,
    String name, {
    int mode = 0x1ED, // 0755
  }) async {
    final conn = await _ensureNfsConn();
    final args = XdrWriter()
      ..writeOpaque(parentDirHandle)
      ..writeString(name)
      // sattr3: set mode only
      ..writeBool(true)
      ..writeUint32(mode)
      ..writeBool(false) // uid
      ..writeBool(false) // gid
      ..writeBool(false) // size
      ..writeUint32(0) // atime DONT_CHANGE
      ..writeUint32(0); // mtime DONT_CHANGE
    final r = await conn.call(
      prog: NfsRpcConstants.nfsProg,
      vers: NfsRpcConstants.nfsVers,
      proc: NfsRpcConstants.nfsProcMkdir,
      auth: auth,
      args: args.toBytes(),
    );
    final status = r.readUint32();
    if (status != NfsRpcConstants.nfsOk) {
      throw NfsException(
        '${nfsStatusName(status)} ($name)',
        statusCode: status,
        operation: 'MKDIR',
      );
    }
    final fh = r.readBool() ? r.readOpaque() : null;
    _skipPostOpAttr(r);
    _skipWccData(r);
    if (fh != null) return fh;
    final looked = await lookup(parentDirHandle, name);
    return looked.fileHandle;
  }

  /// Permanently removes a file named [name] inside [parentDirHandle].
  Future<void> remove(Uint8List parentDirHandle, String name) async {
    final conn = await _ensureNfsConn();
    final args = XdrWriter()
      ..writeOpaque(parentDirHandle)
      ..writeString(name);
    final r = await conn.call(
      prog: NfsRpcConstants.nfsProg,
      vers: NfsRpcConstants.nfsVers,
      proc: NfsRpcConstants.nfsProcRemove,
      auth: auth,
      args: args.toBytes(),
    );
    final status = r.readUint32();
    if (status != NfsRpcConstants.nfsOk) {
      throw NfsException(
        '${nfsStatusName(status)} ($name)',
        statusCode: status,
        operation: 'REMOVE',
      );
    }
    _skipWccData(r);
  }

  /// Renames/moves [fromName] in [fromDirHandle] to [toName] in [toDirHandle].
  Future<void> rename(
    Uint8List fromDirHandle,
    String fromName,
    Uint8List toDirHandle,
    String toName,
  ) async {
    final conn = await _ensureNfsConn();
    final args = XdrWriter()
      ..writeOpaque(fromDirHandle)
      ..writeString(fromName)
      ..writeOpaque(toDirHandle)
      ..writeString(toName);
    final r = await conn.call(
      prog: NfsRpcConstants.nfsProg,
      vers: NfsRpcConstants.nfsVers,
      proc: NfsRpcConstants.nfsProcRename,
      auth: auth,
      args: args.toBytes(),
    );
    final status = r.readUint32();
    if (status != NfsRpcConstants.nfsOk) {
      throw NfsException(
        '${nfsStatusName(status)} ($fromName -> $toName)',
        statusCode: status,
        operation: 'RENAME',
      );
    }
    _skipWccData(r);
    _skipWccData(r);
  }

  Future<void> unmount() async {
    final exported = _mountedExportPath;
    _mountedRootFh = null;
    _mountedExportPath = null;
    if (exported == null || _mountConn == null || _mountConn!.isClosed) return;
    try {
      final args = XdrWriter()..writeString(exported);
      await _mountConn!.call(
        prog: NfsRpcConstants.mountProg,
        vers: NfsRpcConstants.mountVers,
        proc: NfsRpcConstants.mountProcUmnt,
        auth: auth,
        args: args.toBytes(),
        timeout: const Duration(seconds: 3),
      );
    } catch (_) {}
  }

  Future<void> dispose() async {
    await unmount();
    await _nfsConn?.close();
    await _mountConn?.close();
    _nfsConn = null;
    _mountConn = null;
  }
}
