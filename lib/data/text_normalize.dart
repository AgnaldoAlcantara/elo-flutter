import 'dart:math' as math;

const _from = 'áàâãäåéèêëíìîïóòôõöúùûüçñýÿ';
const _to = 'aaaaaaeeeeiiiiooooouuuucnyy';
final _accents = {for (var i = 0; i < _from.length; i++) _from[i]: _to[i]};

String normalizeText(String s) {
  final lower = s.toLowerCase();
  final b = StringBuffer();
  for (final ch in lower.split('')) {
    b.write(_accents[ch] ?? ch);
  }
  return b.toString().trim().split(RegExp(r'\s+')).join(' ');
}

double distanceMeters(double lat1, double lon1, double lat2, double lon2) {
  final dx =
      (lon2 - lon1) * math.cos((lat1 + lat2) / 2 * math.pi / 180) * 111320;
  final dy = (lat2 - lat1) * 110574;
  return math.sqrt(dx * dx + dy * dy);
}
