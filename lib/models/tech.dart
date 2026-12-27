import 'package:flutter/material.dart';

class Tech {
  final String name;
  final String platform;
  final String lang;
  final DateTime date;
  final Color color;

  const Tech({
    required this.name,
    required this.platform,
    required this.lang,
    required this.date,
    required this.color,
  });
}

const Map<String, Color> colorOptions = {
  'Blue': Colors.blue,
  'Red': Colors.red,
  'Green': Colors.green,
  'Orange': Colors.orange,
};

String formatDate(DateTime date) {
  final d = date.day.toString().padLeft(2, '0');
  final m = date.month.toString().padLeft(2, '0');
  return '$d/$m/${date.year}';
}
