/// Short interval label for a rating button: 10m, 5h, 3d, 2.1mo, 1.3y.
String shortDuration(Duration d) {
  if (d.inMinutes < 60) return '${d.inMinutes < 1 ? 1 : d.inMinutes}m';
  if (d.inHours < 24) return '${d.inHours}h';
  final days = d.inDays;
  if (days < 30) return '${days}d';
  if (days < 365) return '${_trim(days / 30)}mo';
  return '${_trim(days / 365)}y';
}

String _trim(double v) {
  final s = v.toStringAsFixed(1);
  return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
}

/// Plain-language "when" for a future moment: "in 20 minutes", "tomorrow".
String whenLabel(DateTime due, DateTime now) {
  final diff = due.difference(now);
  if (diff.inMinutes < 1) return 'now';
  if (diff.inMinutes < 60) {
    final m = diff.inMinutes;
    return 'in $m minute${m == 1 ? '' : 's'}';
  }
  final today = DateTime(now.year, now.month, now.day);
  final dueDay = DateTime(due.year, due.month, due.day);
  final days = dueDay.difference(today).inDays;
  if (days == 0) {
    final h = due.hour.toString().padLeft(2, '0');
    final m = due.minute.toString().padLeft(2, '0');
    return 'today at $h:$m';
  }
  if (days == 1) return 'tomorrow';
  return 'in $days days';
}
