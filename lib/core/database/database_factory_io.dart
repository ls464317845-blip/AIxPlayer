import 'package:drift_flutter/drift_flutter.dart';

import '../storage/media_stats_repository.dart';
import 'app_database.dart';

/// Creates the native Drift SQLite-backed [MediaStatsRepository].
MediaStatsRepository createDefaultMediaStatsRepository() {
  final db = AppDatabase(driftDatabase(name: 'aix_player_db'));
  return DriftMediaStatsRepository(db);
}
