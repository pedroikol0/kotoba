/// Which Japanese voice to use when the person has not picked one.
///
/// Google's voices sound best. Some of them are made on a server, so they stay
/// silent without a connection: with [online] false those are left out.
/// A voice is a map as flutter_tts gives it: `name`, `locale` and, on Android,
/// `network_required` ("1" or "0").
Map<dynamic, dynamic>? preferredVoice(
  List<Map<dynamic, dynamic>> japanese, {
  bool online = true,
}) {
  final usable = [
    for (final v in japanese)
      if (online || !needsNetwork(v)) v,
  ];
  if (usable.isEmpty) return japanese.isEmpty ? null : japanese.first;
  int rank(Map v) {
    final name = '${v['name']}';
    if (name.startsWith('Google')) return 0;
    // Android's Google engine names its server voices "…-network".
    if (needsNetwork(v)) return 1;
    // The good voices of Apple devices.
    if (name.contains('Kyoko') || name.contains('Otoya')) return 2;
    return 3;
  }

  // The first of the best rank, keeping the device's own order.
  return usable.reduce((a, b) => rank(b) < rank(a) ? b : a);
}

bool needsNetwork(Map<dynamic, dynamic> voice) {
  final name = '${voice['name']}';
  return '${voice['network_required']}' == '1' ||
      name.endsWith('-network') ||
      name.startsWith('Google');
}
