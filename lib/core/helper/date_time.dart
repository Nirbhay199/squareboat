String formatUnixTime(int? unix) {
  if (unix == null) return '--:--';
  final dt = DateTime.fromMillisecondsSinceEpoch(unix * 1000);
  final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
  final minute = dt.minute.toString().padLeft(2, '0');
  final period = dt.hour >= 12 ? 'PM' : 'AM';
  return '$hour:$minute $period';
}

double sunProgress(int? sunrise, int? sunset) {
  if (sunrise == null || sunset == null) return 0.0;
  final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
  final total = sunset - sunrise;
  if (total <= 0) return 0.0;
  final elapsed = (now - sunrise).clamp(0, total);
  return elapsed / total;
}
