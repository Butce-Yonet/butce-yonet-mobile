import 'package:intl/intl.dart';

class Currency {
  final int id;
  final String code;
  final String name;
  final String symbol;
  final bool isSymbolRight;
  final int rank;

  const Currency({
    required this.id,
    required this.code,
    required this.name,
    required this.symbol,
    required this.isSymbolRight,
    required this.rank,
  });

  factory Currency.fromJson(Map<String, dynamic> json) {
    return Currency(
      id: json['id'] as int,
      code: json['code'] as String? ?? '',
      name: json['name'] as String? ?? '',
      symbol: json['symbol'] as String? ?? '',
      isSymbolRight: json['isSymbolRight'] as bool? ?? true,
      rank: json['rank'] as int? ?? 0,
    );
  }

  String format(num amount) {
    final formatted = NumberFormat.decimalPatternDigits(locale: 'tr_TR', decimalDigits: 2).format(amount);
    return isSymbolRight ? '$formatted $symbol' : '$symbol$formatted';
  }

  /// Value equality by [id] — needed because the same currency is parsed
  /// independently from several endpoints (the shared `/currencies` list vs.
  /// embedded on a transaction/goal/etc.), so dropdown pre-selection must
  /// match by id rather than by object identity.
  @override
  bool operator ==(Object other) => other is Currency && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
