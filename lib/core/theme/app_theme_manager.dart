import 'package:flutter/material.dart';
import '../../gen/fonts.gen.dart';
import 'color_palette.dart';

abstract class AppThemeManager {


  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: ColorPalette.lightScaffoldBackgroundColor,
    appBarTheme: AppBarTheme(
      backgroundColor: ColorPalette.lightScaffoldBackgroundColor,
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(
        fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w500,
        fontSize: 22,
        color:  ColorPalette.textLightColor,
      ),
    ),
    textTheme: TextTheme(
      headlineSmall: TextStyle(
        fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w700,
        color: ColorPalette.textLightColor,
      ),
      titleLarge: TextStyle(
        fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w700,
        color:ColorPalette.textLightColor,
      ),
      titleMedium: TextStyle(
        fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w700,
        color: ColorPalette.textLightColor,
      ),
      titleSmall: TextStyle(
        fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w700,
        color: ColorPalette.textLightColor,
      ),

    ),
  );


  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ColorPalette.darkScaffoldBackgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: ColorPalette.darkScaffoldBackgroundColor,
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w500,
        fontSize: 22,
        color: Colors.white,
      ),
    ),
    iconTheme: const IconThemeData(color: Colors.white),
    textTheme: TextTheme(
      headlineSmall: TextStyle(
        fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      titleLarge: TextStyle(
        fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      titleMedium: TextStyle(
        fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      titleSmall: TextStyle(
        fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),

    ),
  );


}