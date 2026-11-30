import 'package:flutter/material.dart';
import 'package:my_kharcha/constants/app_colors_ext.dart';

class AppDarkColors {
  AppDarkColors._();

  
  static const Color primary = Color(0xFF1FA06A); 
  static const Color primaryDark = Color(0xFF0B5E3C); 
  static const Color primaryContainer = Color(0xFF123D2B); 
  static const Color onPrimary = Color(0xFFFFFFFF);

  
  static const Color background = Color(0xFF0E1311); 
  static const Color surface = Color(0xFF161C19); 
  static const Color surfaceVariant = Color(0xFF1E2622); 
  static const Color overlay = Color(0xB3000000); 

  
  static const Color textPrimary = Color(0xFFEAF2EE);
  static const Color textSecondary = Color(0xFF9DAEA6);
  static const Color textHint = Color(0xFF6B7C74);
  static const Color textOnHero = Color(0xFFFFFFFF);

  
  static const Color border = Color(0xFF2B3631);
  static const Color divider = Color(0xFF222B27);

  
  static const Color error = Color(0xFFEF5350);
  static const Color deleteButton = Color(0xFFD32F2F);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFB74D);
  static const Color expense = Color(0xFFEF5350);
  static const Color income = Color(0xFF4CAF50);

  
  static const Color progressTrack = Color(0xFF26312C);
  static const Color progressSafe = Color(0xFF1FA06A);
  static const Color progressWarn = Color(0xFFFFB74D);
  static const Color progressOver = Color(0xFFEF5350);

  
  static const Color catFood = Color(0xFF1FA06A);
  static const Color catTransport = Color(0xFF42A5F5);
  static const Color catBills = Color(0xFFFFB74D);
  static const Color catShopping = Color(0xFFAB7BFF);
  static const Color catHealth = Color(0xFFEF5350);
  static const Color catFuel = Color(0xFFFF8A65);
  static const Color catEducation = Color(0xFF26C6DA);
  static const Color catOther = Color(0xFF90A4AE);

  static const List<Color> chartColors = [
    catFood,
    catTransport,
    catBills,
    catShopping,
    catHealth,
    catFuel,
    catEducation,
    catOther,
  ];

  
  static const Color navBackground = Color(0xFF121816);
  static const Color navInactive = Color(0xFF6B7C74);
}

class AppDarkTheme {
  AppDarkTheme._();

  static ThemeData get theme {
    const colorScheme = ColorScheme.dark(
      primary: AppDarkColors.primary,
      onPrimary: AppDarkColors.onPrimary,
      primaryContainer: AppDarkColors.primaryContainer,
      secondary: AppDarkColors.primaryDark,
      surface: AppDarkColors.surface,
      onSurface: AppDarkColors.textPrimary,
      error: AppDarkColors.error,
      outline: AppDarkColors.border,
    );


    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppDarkColors.background,
      extensions: [AppColorsExt.dark],
    );

    return base.copyWith(
      canvasColor: AppDarkColors.background,
      cardColor: AppDarkColors.surface,
      dividerColor: AppDarkColors.divider,
      hintColor: AppDarkColors.textHint,
      primaryColor: AppDarkColors.primary,
      iconTheme: const IconThemeData(color: AppDarkColors.textSecondary),
      dividerTheme: const DividerThemeData(color: AppDarkColors.divider),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppDarkColors.background,
        foregroundColor: AppDarkColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppDarkColors.navBackground,
        selectedItemColor: AppDarkColors.primary,
        unselectedItemColor: AppDarkColors.navInactive,
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: AppDarkColors.surface,
        surfaceTintColor: Colors.transparent,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppDarkColors.surface,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: AppDarkColors.overlay,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppDarkColors.primary,
        linearTrackColor: AppDarkColors.progressTrack,
      ),
    );
  }
}
