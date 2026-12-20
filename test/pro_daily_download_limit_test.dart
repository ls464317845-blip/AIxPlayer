import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aix_player/core/config/pro_features.dart';
import 'package:aix_player/core/providers/app_providers.dart';

void main() {
  group('Pro daily download quota', () {
    test('free entitlement enforces daily limit while pro is unlimited', () {
      const free = ProEntitlement.free(dailyDownloadLimit: 3);
      expect(free.hasUnlimitedDownloads, isFalse);
      expect(free.canStartDownload(0), isTrue);
      expect(free.canStartDownload(2), isTrue);
      expect(free.canStartDownload(3), isFalse);
      expect(free.canStartDownload(5), isFalse);
      expect(free.remainingDownloads(0), 3);
      expect(free.remainingDownloads(2), 1);
      expect(free.remainingDownloads(4), 0);

      const pro = ProEntitlement.pro();
      expect(pro.hasUnlimitedDownloads, isTrue);
      expect(pro.canStartDownload(999), isTrue);
      expect(pro.remainingDownloads(999), isNull);
    });

    test('AppPreferences tracks daily download count and resets next day', () {
      final day1 = DateTime(2026, 12, 20, 10, 0);
      final day2 = DateTime(2026, 12, 21, 0, 5);

      final container = ProviderContainer(
        overrides: [
          initialAppPreferencesProvider.overrideWithValue(
            const AppPreferences(),
          ),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(appPreferencesProvider.notifier);
      expect(
        container.read(appPreferencesProvider).downloadsUsedOn(day1),
        0,
      );

      notifier.recordDailyDownload(day1);
      notifier.recordDailyDownload(day1);
      notifier.recordDailyDownload(day1);

      expect(
        container.read(appPreferencesProvider).downloadsUsedOn(day1),
        3,
      );
      expect(
        container.read(appPreferencesProvider).downloadsUsedOn(day2),
        0,
      );

      // Next calendar day starts fresh at 1.
      notifier.recordDailyDownload(day2);
      expect(
        container.read(appPreferencesProvider).downloadsUsedOn(day2),
        1,
      );
    });
  });
}
