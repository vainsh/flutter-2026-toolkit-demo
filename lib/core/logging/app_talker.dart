import 'package:talker_flutter/talker_flutter.dart';

/// Central observability logger shared across Dio, state management, and UI.
Talker createAppTalker() {
  return TalkerFlutter.init(
    settings: TalkerSettings(useConsoleLogs: true, maxHistoryItems: 500),
  );
}
