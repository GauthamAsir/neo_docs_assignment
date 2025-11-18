import 'dart:ui';

class RiskRangeModel {
  final String range;
  final String meaning;
  final String color;
  final int minRange;
  final int maxRange;

  RiskRangeModel({
    required this.range,
    required this.meaning,
    required this.color,
    required this.minRange,
    required this.maxRange,
  });

  Color? get getColor => _parseColor(color);

  static Color? _parseColor(String? hex) {
    if (hex == null) {
      return null;
    }
    hex = hex.toUpperCase().replaceAll('#', '');
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    return Color(int.parse('0x$hex'));
  }

  factory RiskRangeModel.fromJson(Map<String, dynamic> json) {
    final rawRange = json['range'] as String;

    final split = rawRange.split('-');
    int? min;
    int? max;

    if (split.isNotEmpty) {
      min = int.tryParse(split.first);
    }

    if (split.length > 1) {
      max = int.tryParse(split.last);
    }

    return RiskRangeModel(
      range: rawRange,
      meaning: json['meaning'] as String,
      color: json['color'] as String,
      maxRange: max ?? 0,
      minRange: min ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'range': range, 'meaning': meaning, 'color': color};
  }
}