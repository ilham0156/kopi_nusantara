import 'package:flutter/material.dart';

class AppColors {
  static const forest = Color(0xFF1F3D36);
  static const forestSoft = Color(0xFF2F5A50);
  static const amber = Color(0xFFE8A33D);
  static const background = Color(0xFFEEF2EF);
  static const surface = Colors.white;
  static const ink = Color(0xFF16231F);
  static const muted = Color(0xFF6B7C76);
  static const heart = Color(0xFFD64550);
}

class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.forest,
          primary: AppColors.forest,
          secondary: AppColors.amber,
        ),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
              fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white),
          titleMedium: TextStyle(
              fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink),
          bodySmall: TextStyle(fontSize: 12, color: AppColors.muted),
        ),
      );
}

String formatRupiah(int value) {
  final s = value.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp$buf';
}