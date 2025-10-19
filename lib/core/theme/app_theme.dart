import 'package:flutter/material.dart';
import 'button_styles.dart';
import 'text_styles.dart';

class AppTheme {
  // Private constructor to prevent instantiation
  AppTheme._();

  static ShapeBorder get profileCardShape {
    return RoundedRectangleBorder(borderRadius: BorderRadius.circular(16));
  }

  static BoxDecoration get profileCardDecoration {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      gradient: const LinearGradient(
        colors: [Colors.blueAccent, Colors.lightBlueAccent],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    );
  }

  static ThemeData get theme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1A1A1A),
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      elevatedButtonTheme: elevatedButtonTheme,
      outlinedButtonTheme: outlinedButtonTheme,
      textButtonTheme: textButtonTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      // To hide the debug banner, set debugShowCheckedModeBanner to false
      // in the MaterialApp widget.
      // Example:
      // MaterialApp(
      //   debugShowCheckedModeBanner: false,
      //   theme: AppTheme.theme,
      //   home: const MyHomePage(),
      // );
    );
  }
}
