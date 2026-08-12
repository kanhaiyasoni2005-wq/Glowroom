import 'package:flutter/material.dart';
import 'package:glowroom/consonant/appcolous.dart';

class Appthem {
  Appthem._();


static  ThemeData lightTheme = ThemeData(
  fontFamily: "Popins",
  scaffoldBackgroundColor: AppColours.white,
  
  appBarTheme: AppBarTheme(
    centerTitle: true,
    foregroundColor: AppColours.black,
    backgroundColor: AppColours.white,

  ),
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: AppColours.primarycolour),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      
    ),
  ),
  cardTheme: CardThemeData(
    color: AppColours.background,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),

    ),
    
  )

);

}