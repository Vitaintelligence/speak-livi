import 'package:flutter/material.dart';

/// The warm "paper" look: ivory background, ink text, one coral accent.
class Paper {
  static const paper = Color(0xFFFBF2EC);
  static const card = Color(0xFFFFFCF8);
  static const note = Color(0xFFFFF3D6);
  static const ink = Color(0xFF1C1915);
  static const soft = Color(0xFF6B6760);
  static const line = Color(0xFFEADFD5);
  static const coral = Color(0xFFE25858);
  static const action = Color(0xFFCC3D3D);
  static const night = Color(0xFF1F1C2B);

  static const display = TextStyle(
      fontSize: 32, fontWeight: FontWeight.w800, height: 1.1, letterSpacing: -0.9, color: ink);
  static const accent = TextStyle(
      fontFamily: 'Georgia',
      fontFamilyFallback: ['serif'],
      fontStyle: FontStyle.italic,
      fontWeight: FontWeight.w700,
      color: coral);
  static const hand = TextStyle(fontFamily: 'CaveatBrush', fontSize: 32, color: ink);

  static BoxDecoration box({Color color = card, double radius = 22}) => BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: line),
        boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4))],
      );

  static ThemeData theme() => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: paper,
        colorScheme: ColorScheme.fromSeed(seedColor: coral, surface: paper),
      );
}
