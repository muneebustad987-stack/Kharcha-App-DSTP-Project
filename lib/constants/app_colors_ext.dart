import 'package:flutter/material.dart';
import 'package:my_kharcha/constants/app_colors.dart';

@immutable
class AppColorsExt extends ThemeExtension<AppColorsExt> {
  final Color greenBg;
  final Color bottomNavBarBg;
  final Color blackTxt;
  final Color appBg;
  final Color greyTxt;
  final Color lightGreen;
  final Color linearBarLight;
  final Color iconBackground;

  const AppColorsExt({
    required this.greenBg,
    required this.bottomNavBarBg,
    required this.blackTxt,
    required this.appBg,
    required this.greyTxt,
    required this.lightGreen,
    required this.linearBarLight,
    required this.iconBackground,
  });

  static const light = AppColorsExt(
    greenBg: AppColors.greenBg,
    bottomNavBarBg: AppColors.bottomNavBarBg,
    blackTxt: AppColors.blackTxt,
    appBg: AppColors.appBg,
    greyTxt: AppColors.greyTxt,
    lightGreen: AppColors.lightGreen,
    linearBarLight: AppColors.linearBarLight,
    iconBackground: Color(AppColors.iconBackground),
  );

  static const dark = AppColorsExt(
    greenBg: Color(0xFF1FA06A),
    bottomNavBarBg: Color(0xFF161C19),
    blackTxt: Color(0xFFEAF2EE),
    appBg: Color(0xFF0E1311),
    greyTxt: Color(0xFF9DAEA6),
    lightGreen: Color(0xFF123D2B),
    linearBarLight: Color(0xFF3DBB8F),
    iconBackground: Color(0xFF3A2F14),
  );

  @override
  AppColorsExt copyWith({
    Color? greenBg,
    Color? bottomNavBarBg,
    Color? blackTxt,
    Color? appBg,
    Color? greyTxt,
    Color? lightGreen,
    Color? linearBarLight,
    Color? iconBackground,
  }) {
    return AppColorsExt(
      greenBg: greenBg ?? this.greenBg,
      bottomNavBarBg: bottomNavBarBg ?? this.bottomNavBarBg,
      blackTxt: blackTxt ?? this.blackTxt,
      appBg: appBg ?? this.appBg,
      greyTxt: greyTxt ?? this.greyTxt,
      lightGreen: lightGreen ?? this.lightGreen,
      linearBarLight: linearBarLight ?? this.linearBarLight,
      iconBackground: iconBackground ?? this.iconBackground,
    );
  }

  @override
  AppColorsExt lerp(ThemeExtension<AppColorsExt>? other, double t) {
    if (other is! AppColorsExt) return this;
    return AppColorsExt(
      greenBg: Color.lerp(greenBg, other.greenBg, t)!,
      bottomNavBarBg: Color.lerp(bottomNavBarBg, other.bottomNavBarBg, t)!,
      blackTxt: Color.lerp(blackTxt, other.blackTxt, t)!,
      appBg: Color.lerp(appBg, other.appBg, t)!,
      greyTxt: Color.lerp(greyTxt, other.greyTxt, t)!,
      lightGreen: Color.lerp(lightGreen, other.lightGreen, t)!,
      linearBarLight: Color.lerp(linearBarLight, other.linearBarLight, t)!,
      iconBackground: Color.lerp(iconBackground, other.iconBackground, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColorsExt get colors =>
      Theme.of(this).extension<AppColorsExt>() ??
      (Theme.of(this).brightness == Brightness.dark
          ? AppColorsExt.dark
          : AppColorsExt.light);
}