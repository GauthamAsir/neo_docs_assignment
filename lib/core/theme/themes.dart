import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_colors.dart';

class FontFamily {
  static const poppins = 'Poppins';
}

class Themes {
  static ColorScheme get lightScheme => ColorScheme.fromSeed(
    seedColor: AppColors.primaryColor,
    surface: AppColors.backgroundColor,
    secondary: AppColors.secondaryColor,
    onSurface: AppColors.textColor,
  );

  static ColorScheme get darkScheme => ColorScheme.fromSeed(
    seedColor: AppColors.primaryColor,
    brightness: Brightness.dark,
    surface: AppColors.darkBackgroundColor,
    secondary: AppColors.darkSecondaryColor,
    onSurface: AppColors.darkTextColor,
  );

  static ThemeData get light => ThemeData(
    colorScheme: lightScheme,
    useMaterial3: true,
    typography: Typography.material2021(
      white: ThemeData.light().textTheme.copyWith().apply(
        fontFamily: FontFamily.poppins,
        bodyColor: AppColors.textColor,
      ),
      black: ThemeData.dark().textTheme.copyWith().apply(
        fontFamily: FontFamily.poppins,
        bodyColor: AppColors.darkTextColor,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: lightScheme.surface,
      elevation: 1,
      titleTextStyle: const TextStyle(
        color: AppColors.textColor,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        fontFamily: FontFamily.poppins,
      ),
      iconTheme: const IconThemeData(color: AppColors.textColor),
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      hintStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400, fontFamily: FontFamily.poppins),
      labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400, fontFamily: FontFamily.poppins),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.inputFilledDarkColor, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.secondaryColor, width: 1.5),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        minimumSize: WidgetStateProperty.all(const Size.fromHeight(48)),
        side: WidgetStateProperty.all(BorderSide(color: lightScheme.primary, width: 1.5)),
        textStyle: WidgetStateProperty.all(
          TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: lightScheme.primary,
            fontFamily: FontFamily.poppins,
          ),
        ),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        minimumSize: WidgetStateProperty.all(const Size.fromHeight(48)),
        textStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, fontFamily: FontFamily.poppins),
        ),
        foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.disabled)) {
            return Colors.grey.shade400;
          }
          return Colors.white;
        }),
        backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.disabled)) {
            return Colors.grey.shade300;
          }
          return lightScheme.primary;
        }),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
      ),
    ),
  );

  static ThemeData get dark => ThemeData(
    colorScheme: darkScheme,
    useMaterial3: true,
    typography: Typography.material2021(
      white: ThemeData.light().textTheme.copyWith().apply(
        fontFamily: FontFamily.poppins,
        bodyColor: AppColors.textColor,
      ),
      black: ThemeData.dark().textTheme.copyWith().apply(
        fontFamily: FontFamily.poppins,
        bodyColor: AppColors.darkTextColor,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: darkScheme.surface,
      elevation: 1,
      titleTextStyle: const TextStyle(
        color: AppColors.darkTextColor,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        fontFamily: FontFamily.poppins,
      ),
      iconTheme: const IconThemeData(color: AppColors.textColor),
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      hintStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.poppins,
        color: AppColors.darkTextColor,
      ),
      labelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        fontFamily: FontFamily.poppins,
        color: AppColors.darkTextColor,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.inputFilledLightColor, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.darkSecondaryColor, width: 1.5),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        minimumSize: WidgetStateProperty.all(const Size.fromHeight(48)),
        side: WidgetStateProperty.all(BorderSide(color: darkScheme.primary, width: 1.5)),
        textStyle: WidgetStateProperty.all(
          TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: darkScheme.primary,
            fontFamily: FontFamily.poppins,
          ),
        ),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        minimumSize: WidgetStateProperty.all(const Size.fromHeight(48)),
        textStyle: WidgetStateProperty.all(
          const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            fontFamily: FontFamily.poppins,
            color: AppColors.darkTextColor,
          ),
        ),
        foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.disabled)) {
            return Colors.grey.shade400;
          }
          return Colors.white;
        }),
        backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.disabled)) {
            return Colors.grey.shade300;
          }
          return lightScheme.primary;
        }),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
      ),
    ),
  );
}

// Providers for themes
final lightTheme = Provider<ThemeData>((ref) => Themes.light);
final darkTheme = Provider<ThemeData>((ref) => Themes.dark);
