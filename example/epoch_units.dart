import 'package:safe_json_mapper/safe_json_mapper.dart';

/// The API supplies Unix seconds, even when the JSON number has no fraction.
DateTime? readCreatedAt(num? seconds) {
  if (seconds == null || !seconds.isFinite) return null;
  final milliseconds = (seconds * 1000).round();
  return SafeJsonMapper.toDateTime(milliseconds, 'created_at')?.toUtc();
}

void main() {
  for (final seconds in [1704067200, 1704067200.125]) {
    // ignore: avoid_print
    print(readCreatedAt(seconds)?.toIso8601String());
  }
}
