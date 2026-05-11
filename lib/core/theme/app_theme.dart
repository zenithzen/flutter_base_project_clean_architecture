import 'package:flutter/material.dart';
import 'appcolors.dart';
class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: Appcolors.primaryBackground,
    colorScheme: ColorScheme.light(
      primary: Appcolors.primaryColor,
     
    ),
    appBarTheme: const AppBarTheme(
     centerTitle: true,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Appcolors.lightText,fontSize: 16),
    ),
   
    
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Appcolors.darkBackground,
    colorScheme: ColorScheme.dark(
      primary: Appcolors.darkPrimary,
     
    ),
    appBarTheme: const AppBarTheme(
     centerTitle: true,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Appcolors.darkText,fontSize: 16),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Appcolors.darkPrimary,
        foregroundColor: Appcolors.darkText,
      ),
    ),
   
  );

  
}