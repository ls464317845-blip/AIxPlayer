import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Master compile-time flag to enable Pro-only features in release builds
/// (`--dart-define=ENABLE_PRO_FEATURES=true` or via `.env.local`).
const bool kEnableProFeatures = bool.fromEnvironment(
  'ENABLE_PRO_FEATURES',
  defaultValue: false,
);

/// Fine-grained compile-time flag for the `.nomedia` hidden folder lock feature.
/// Falls back to [kEnableProFeatures] when omitted.
const bool kEnableFolderLockFlag = bool.fromEnvironment(
  'ENABLE_FOLDER_LOCK',
  defaultValue: kEnableProFeatures,
);

/// Centralized Pro feature entitlement snapshot.
///
/// Today this is driven by [kDebugMode] (always enabled on developer debug
/// devices) plus compile-time `--dart-define` flags (disabled in public
/// GitHub Releases by default). In the future, license-key / IAP verification
/// can be plugged into [proEntitlementProvider] without changing UI call sites.
@immutable
class ProEntitlement {
  const ProEntitlement({
    required this.isPro,
    required this.canUseFolderLock,
  });

  /// Default runtime entitlement: enabled in Debug builds or when explicitly
  /// opted in via `--dart-define`, disabled in public Release builds.
  factory ProEntitlement.fromBuildConfig() {
    final unlockedPro = kDebugMode || kEnableProFeatures;
    final unlockedFolderLock = kDebugMode || kEnableFolderLockFlag;
    return ProEntitlement(
      isPro: unlockedPro,
      canUseFolderLock: unlockedFolderLock,
    );
  }

  /// Convenience preset representing a public Free release build.
  const ProEntitlement.free()
      : isPro = false,
        canUseFolderLock = false;

  /// Convenience preset representing an unlocked Pro build.
  const ProEntitlement.pro()
      : isPro = true,
        canUseFolderLock = true;

  final bool isPro;
  final bool canUseFolderLock;
}

/// Global provider for checking Pro feature access across the UI.
final proEntitlementProvider = Provider<ProEntitlement>(
  (ref) => ProEntitlement.fromBuildConfig(),
);
