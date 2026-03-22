import 'package:flutter/material.dart';

class AppColors {
  // Primary Gold
  static const Color primary = Color(0xFF745B00);
  static const Color primaryContainer = Color(0xFFD5AF37);
  static const Color primaryFixedDim = Color(0xFFEAC249);
  static const Color primaryFixed = Color(0xFFFFE08B);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF564300);

  // Surface
  static const Color surface = Color(0xFFFAF9F8);
  static const Color surfaceBright = Color(0xFFFAF9F8);
  static const Color surfaceDim = Color(0xFFDADAD9);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF4F3F2);
  static const Color surfaceContainer = Color(0xFFEEEEED);
  static const Color surfaceContainerHigh = Color(0xFFE9E8E7);
  static const Color surfaceContainerHighest = Color(0xFFE3E2E1);

  // On Surface
  static const Color onSurface = Color(0xFF1A1C1C);
  static const Color onSurfaceVariant = Color(0xFF4D4635);
  static const Color background = Color(0xFFFAF9F8);
  static const Color onBackground = Color(0xFF1A1C1C);

  // Secondary
  static const Color secondary = Color(0xFF5F5E5E);
  static const Color secondaryContainer = Color(0xFFE2DFDE);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onSecondaryContainer = Color(0xFF636262);

  // Outline
  static const Color outline = Color(0xFF7F7663);
  static const Color outlineVariant = Color(0xFFD0C5AF);

  // Error
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onError = Color(0xFFFFFFFF);

  // Inverse
  static const Color inverseSurface = Color(0xFF2F3130);
  static const Color inverseOnSurface = Color(0xFFF1F0F0);
  static const Color inversePrimary = Color(0xFFEAC249);

  // Gradients
  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF745B00), Color(0xFFD5AF37)],
  );

  static const LinearGradient heroOverlay = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0x66000000)],
  );
}
