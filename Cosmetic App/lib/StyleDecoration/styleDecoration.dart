import 'package:flutter/material.dart';

class CustomTextStyle {
  static var textFormFieldRegular = TextStyle(
      fontSize: 16,
      fontFamily: "Helvetica",
      color: Colors.black,
      fontWeight: FontWeight.w400);

  static var textFormFieldLight =
      textFormFieldRegular.copyWith(fontWeight: FontWeight.w200);

  static var textFormFieldMedium =
      textFormFieldRegular.copyWith(fontWeight: FontWeight.w500);

  static var textFormFieldSemiBold =
      textFormFieldRegular.copyWith(fontWeight: FontWeight.w600);

  static var textFormFieldBold =
      textFormFieldRegular.copyWith(fontWeight: FontWeight.w700);

  static var textFormFieldBlack =
      textFormFieldRegular.copyWith(fontWeight: FontWeight.w900);
}

// Nykaa-inspired Colors for Cosmetic App
class CosmeticAppColors {
  // Primary Pink palette from your logo
  static const primaryPink = Color(0xFFE91E63); // Main brand pink
  static const primaryPinkLight = Color(0xFFF06292); // Light pink
  static const primaryPinkDark = Color(0xFFC2185B); // Dark pink

  // Secondary colors
  static const accentPurple = Color(0xFF9C27B0); // Purple accent
  static const accentPurpleLight = Color(0xFFBA68C8);

  // Neutral colors
  static const white = Color(0xFFFFFFFF);
  static const lightGray = Color(0xFFF5F5F5);
  static const mediumGray = Color(0xFF9E9E9E);
  static const darkGray = Color(0xFF424242);
  static const black = Color(0xFF212121);

  // Background gradients
  static const gradientStart = Color(0xFFE91E63);
  static const gradientEnd = Color(0xFF9C27B0);

  // Shadows and overlays
  static const shadowColor = Color(0x1AE91E63);
  static const overlayColor = Color(0x0DE91E63);
}
