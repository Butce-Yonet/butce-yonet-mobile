import 'package:flutter/material.dart';

class UserLabel {
  final int id;
  final String name;
  final String colorCode;

  const UserLabel({required this.id, required this.name, required this.colorCode});

  factory UserLabel.fromJson(Map<String, dynamic> json) {
    return UserLabel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      colorCode: json['colorCode'] as String? ?? '#7366FF',
    );
  }

  Color get color {
    final hex = colorCode.replaceFirst('#', '');
    final value = int.tryParse(hex.length == 6 ? 'FF$hex' : hex, radix: 16);
    return value != null ? Color(value) : const Color(0xFF7366FF);
  }
}
