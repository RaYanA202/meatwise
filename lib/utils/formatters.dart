/// `30` -> `30 menit`, `90` -> `1,5 jam`, `240` -> `4 jam`.
String formatDuration(int minutes) {
  if (minutes < 60) return '$minutes menit';
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (rest == 0) return '$hours jam';
  if (rest == 30) return '$hours,5 jam';
  return '$hours jam $rest mnt';
}
