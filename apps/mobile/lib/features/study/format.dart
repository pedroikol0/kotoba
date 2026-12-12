import '../../l10n/locale_controller.dart';

/// Short interval label for a rating button: 10m, 5h, 3d, 2.1mo, 1.3y.
String shortDuration(Duration d) {
  if (d.inMinutes < 60) {
    return tr.durMinutes('${d.inMinutes < 1 ? 1 : d.inMinutes}');
  }
  if (d.inHours < 24) return tr.durHours('${d.inHours}');
  final days = d.inDays;
  if (days < 30) return tr.durDays('$days');
  if (days < 365) return tr.durMonths(_trim(days / 30));
  return tr.durYears(_trim(days / 365));
}

String _trim(double v) {
  final s = v.toStringAsFixed(1);
  return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
}

/// Plain-language "when" for a future moment: "in 20 minutes", "tomorrow".
String whenLabel(DateTime due, DateTime now) {
  final diff = due.difference(now);
  if (diff.inMinutes < 1) return tr.whenNow;
  if (diff.inMinutes < 60) return tr.whenInMinutes(diff.inMinutes);
  final today = DateTime(now.year, now.month, now.day);
  final dueDay = DateTime(due.year, due.month, due.day);
  final days = dueDay.difference(today).inDays;
  if (days == 0) {
    final h = due.hour.toString().padLeft(2, '0');
    final m = due.minute.toString().padLeft(2, '0');
    return tr.whenTodayAt('$h:$m');
  }
  if (days == 1) return tr.whenTomorrow;
  return tr.whenInDays(days);
}
