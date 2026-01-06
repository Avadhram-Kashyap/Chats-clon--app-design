import 'package:flutter/material.dart';

import 'appcolors.dart';

class AppTheme{
  static final ThemeData lightMode=ThemeData(
  scaffoldBackgroundColor: AppColors.scaffoldlight,
    brightness: Brightness.light,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonlightmode,
        foregroundColor: AppColors.textlightmode,),
    ),
    textTheme: TextTheme(
      bodySmall: TextStyle(color: AppColors.textlightmode),
      bodyLarge: TextStyle(color: AppColors.textlightmode),
    ),
  );
 static final ThemeData darkMode=ThemeData(
  scaffoldBackgroundColor: AppColors.scaffolddark,
     brightness: Brightness.dark,
     elevatedButtonTheme: ElevatedButtonThemeData(
       style: ElevatedButton.styleFrom(
         backgroundColor: AppColors.buttondarkmode,
         foregroundColor: AppColors.textdarkmode,),),
     textTheme: TextTheme(
       bodySmall: TextStyle(color: AppColors.textdarkmode),
       bodyLarge: TextStyle(color: AppColors.textdarkmode),

     ),
 );
}