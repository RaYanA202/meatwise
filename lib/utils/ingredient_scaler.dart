/// Mesin skala takaran bahan resep (Kalkulator Porsi).
///
/// Aturan:
///  * Angka takaran (bulat, desimal `1,5` / `2.5`, pecahan `½ ¼ ¾ ⅓ ⅔ ⅛`,
///    pecahan campuran `1½`, rentang `4–5`) dikalikan `target / base`.
///  * Angka non-takaran TIDAK diubah: ukuran (`2 cm`, `3–4 cm`, `5x5 cm`),
///    suhu (`170°C`), durasi (`10 menit`), instruksi potong (`potong 4`,
///    `potong 2 bagian`), dan berat per buah (`@200 g`).
///  * Format hasil mengikuti satuannya:
///      - g / ml / kg / liter / ons -> desimal koma maks. 1 digit
///        (`2,5 ons`); g & ml >= 20 dibulatkan (`813 g`). Satuan ikut
///        menyesuaikan: `0,5 kg` -> `500 g`, `1.500 ml` -> `1,5 liter`.
///      - sdm / sdt -> pecahan bila cocok (`¾ sdt`, `1⅓ sdm`), selain itu
///        desimal maks. 1 digit (`1,2 sdm`).
///      - satuan hitung yang bisa dibagi (buah, siung, batang, pcs, ...) ->
///        pecahan dapur (< 1), kelipatan ½ (< 3), atau bilangan bulat (>= 3).
///      - satuan yang tidak bisa dibagi (lembar, butir, tangkai, tusuk, ...)
///        -> bilangan bulat terdekat, minimal 1 (`⅔ lembar` -> `1 lembar`).
library;

const Map<String, double> _fractionValues = {
  '⅛': 1 / 8,
  '¼': 1 / 4,
  '⅓': 1 / 3,
  '½': 1 / 2,
  '⅔': 2 / 3,
  '¾': 3 / 4,
};

const String _fractionChars = '½¼¾⅓⅔⅛';
const String _numberPattern =
    '(?:\\d+(?:[.,]\\d+)*[$_fractionChars]?|[$_fractionChars])';

/// Grup: 1 angka, 2 pemisah rentang, 3 angka kedua, 4 spasi, 5 satuan.
/// Lookbehind mencegah angka yang menempel pada huruf/kode (`Omega-3`, `x5`).
final RegExp _quantity = RegExp(
  '(?<![\\p{L}\\d][-–]?)($_numberPattern)'
  '(?:(\\s*[–-]\\s*)($_numberPattern))?'
  '(?:(\\s*)([\\p{L}°%]+))?',
  unicode: true,
);

final RegExp _wordBefore = RegExp(r'(\p{L}+)\s*$', unicode: true);
final RegExp _thousands = RegExp(r'^\d{1,3}(?:\.\d{3})+$');

/// Satuan yang menandakan angka bukan takaran (ukuran, suhu, waktu).
const Set<String> _protectedUnits = {
  'cm',
  'mm',
  'menit',
  'mnt',
  'jam',
  'detik',
  'derajat',
  'kali',
  'x',
  '×',
  '%',
};

/// Kata sebelum angka yang menandakan instruksi memotong, bukan jumlah.
const Set<String> _protectedPreviousWords = {
  'potong',
  'dipotong',
  'belah',
  'dibelah',
  'bagi',
  'dibagi',
  'ukuran',
};

const Set<String> _gramUnits = {'g', 'gr', 'gram'};
const Set<String> _mlUnits = {'ml', 'cc'};
const Set<String> _literUnits = {'l', 'liter', 'ltr'};
const Set<String> _metricUnits = {
  ..._gramUnits,
  ..._mlUnits,
  ..._literUnits,
  'kg',
  'ons',
};

const Set<String> _spoonUnits = {
  'sdm',
  'sdt',
  'sendok',
  'cangkir',
  'gelas',
  'cup',
};

/// Benda kecil yang tidak realistis dipakai pecahan (daun, cengkeh, tusuk).
const Set<String> _wholeUnits = {
  'lembar',
  'helai',
  'butir',
  'biji',
  'tangkai',
  'tusuk',
  'keping',
  'cengkeh',
};

enum _Style { metric, spoon, count, whole }

/// Skala satu baris bahan dari [baseServings] ke [targetServings] porsi.
/// Bila porsinya sama (atau tidak valid), string asli dikembalikan persis.
String scaleIngredient(
  String ingredient, {
  required int baseServings,
  required int targetServings,
}) {
  if (baseServings == targetServings ||
      baseServings <= 0 ||
      targetServings <= 0) {
    return ingredient;
  }
  final factor = targetServings / baseServings;

  return ingredient.replaceAllMapped(_quantity, (match) {
    final original = match[0]!;
    final unit = match[5] ?? '';
    final unitKey = unit.toLowerCase();
    if (_isProtected(ingredient.substring(0, match.start), unitKey)) {
      return original;
    }

    final first = _parse(match[1]!);
    final second = match[3] == null ? null : _parse(match[3]!);
    if (first == null || (match[3] != null && second == null)) return original;

    final style = _styleFor(unitKey, hasFraction: _hasFraction(original));
    var low = first * factor;
    var high = second == null ? null : second * factor;
    var unitOut = unit;

    if (style == _Style.metric) {
      final converted = _convertMetric(unitKey, low, high);
      if (converted != null) (low, high, unitOut) = converted;
    }

    final lowText = _format(low, style, unitOut.toLowerCase());
    final highText = high == null
        ? null
        : _format(high, style, unitOut.toLowerCase());
    final numbers = highText == null || highText == lowText
        ? lowText
        : '$lowText${match[2]}$highText';
    return unit.isEmpty ? numbers : '$numbers${match[4]}$unitOut';
  });
}

/// Skala seluruh daftar bahan sekaligus.
List<String> scaleIngredients(
  List<String> ingredients, {
  required int baseServings,
  required int targetServings,
}) => [
  for (final ingredient in ingredients)
    scaleIngredient(
      ingredient,
      baseServings: baseServings,
      targetServings: targetServings,
    ),
];

bool _isProtected(String before, String unitKey) {
  if (_protectedUnits.contains(unitKey) || unitKey.startsWith('°')) {
    return true;
  }
  final trimmed = before.trimRight();
  if (trimmed.endsWith('@')) return true; // berat per buah, mis. @200 g

  final previous = _wordBefore.firstMatch(trimmed)?.group(1)?.toLowerCase();
  return previous != null && _protectedPreviousWords.contains(previous);
}

bool _hasFraction(String text) =>
    text.runes.any((r) => _fractionChars.runes.contains(r));

_Style _styleFor(String unitKey, {required bool hasFraction}) {
  if (_spoonUnits.contains(unitKey)) return _Style.spoon;
  if (_metricUnits.contains(unitKey)) {
    // `½ ons` ditulis sebagai pecahan -> pertahankan gaya pecahan.
    return hasFraction ? _Style.spoon : _Style.metric;
  }
  if (_wholeUnits.contains(unitKey)) return _Style.whole;
  return _Style.count;
}

/// g <-> kg dan ml <-> liter agar angka tetap enak dibaca.
(double, double?, String)? _convertMetric(
  String unitKey,
  double low,
  double? high,
) {
  final top = high ?? low;
  if (_gramUnits.contains(unitKey) && low >= 1000) {
    return (low / 1000, high == null ? null : high / 1000, 'kg');
  }
  if (unitKey == 'kg' && top < 1) {
    return (low * 1000, high == null ? null : high * 1000, 'g');
  }
  if (_mlUnits.contains(unitKey) && low >= 1000) {
    return (low / 1000, high == null ? null : high / 1000, 'liter');
  }
  if (_literUnits.contains(unitKey) && top < 1) {
    return (low * 1000, high == null ? null : high * 1000, 'ml');
  }
  return null;
}

double? _parse(String token) {
  var text = token;
  var fraction = 0.0;
  final value = _fractionValues[text.substring(text.length - 1)];
  if (value != null) {
    fraction = value;
    text = text.substring(0, text.length - 1);
  }
  if (text.isEmpty) return fraction;

  text = _thousands.hasMatch(text)
      ? text.replaceAll('.', '')
      : text.replaceAll(',', '.');
  final whole = double.tryParse(text);
  if (whole == null || !whole.isFinite) return null;
  return whole + fraction;
}

String _format(double value, _Style style, String unitKey) => switch (style) {
  _Style.metric => _formatMetric(value, unitKey),
  _Style.spoon => _formatSpoon(value),
  _Style.count => _formatCount(value),
  _Style.whole => _formatInt(value < 1 ? 1 : value.round()),
};

String _formatMetric(double value, String unitKey) {
  final roundsToInteger =
      _gramUnits.contains(unitKey) || _mlUnits.contains(unitKey);
  if (roundsToInteger && value >= 20) return _formatInt(value.round());
  final rounded = (value * 10).round() / 10;
  return _formatDecimal(rounded == 0 ? 0.1 : rounded);
}

String _formatSpoon(double value) {
  if (value < 1 / 8) return '⅛';
  final whole = value.floorToDouble();
  final rest = value - whole;
  const candidates = [0.0, 1 / 8, 1 / 4, 1 / 3, 1 / 2, 2 / 3, 3 / 4, 1.0];
  for (final candidate in candidates) {
    if ((rest - candidate).abs() <= 0.03) {
      return _formatFraction(whole + candidate);
    }
  }
  return _formatDecimal((value * 10).round() / 10);
}

String _formatCount(double value) {
  if (value >= 3) return _formatInt(value.round());
  if (value >= 1) return _formatFraction((value * 2).round() / 2);
  const candidates = [1 / 4, 1 / 3, 1 / 2, 2 / 3, 3 / 4, 1.0];
  var best = candidates.first;
  for (final candidate in candidates) {
    if ((value - candidate).abs() < (value - best).abs()) best = candidate;
  }
  return _formatFraction(best);
}

/// `2.5` -> `2½`, `0.75` -> `¾`, `3.0` -> `3`.
String _formatFraction(double value) {
  final whole = (value + 1e-9).floor();
  final rest = value - whole;
  if (rest < 1e-6) return _formatInt(whole);
  for (final entry in _fractionValues.entries) {
    if ((rest - entry.value).abs() < 1e-6) {
      return whole == 0 ? entry.key : '$whole${entry.key}';
    }
  }
  return _formatDecimal((value * 10).round() / 10);
}

/// `1.2` -> `1,2`; `3.0` -> `3`.
String _formatDecimal(double value) {
  if (value == value.roundToDouble()) return _formatInt(value.round());
  return value.toStringAsFixed(1).replaceAll('.', ',');
}

/// `1200` -> `1.200` (pemisah ribuan Indonesia).
String _formatInt(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}
