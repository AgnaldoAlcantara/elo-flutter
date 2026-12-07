import 'package:flutter/material.dart';

import 'features/auth/login_page.dart';

class EloDengueApp extends StatelessWidget {
  const EloDengueApp({super.key});

  static const navy = Color(0xFF123C52);
  static const teal = Color(0xFF00A7A0);
  static const blue = Color(0xFF1687C9);

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: teal,
      primary: teal,
      secondary: blue,
      surface: const Color(0xFFF7FAFB),
    );
    return MaterialApp(
      title: 'EloDengue',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFF7FAFB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7FAFB),
          foregroundColor: navy,
          centerTitle: false,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          hintStyle: const TextStyle(color: Color(0xFF8998A0)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFDCE5E8)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFDCE5E8)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: teal, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 15,
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFE4ECEE)),
          ),
        ),
      ),
      home: const LoginPage(),
    );
  }
}
