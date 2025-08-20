import 'package:flutter/material.dart';
import 'package:black_bird/Core/theme/app_pallete.dart';

class AppTheme {
  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: Colors.black,
    cardColor: Colors.grey[900],
    primaryColor: Pallete.maincolor,
    iconTheme: const IconThemeData(color: Colors.white),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white70),
    ),
  );

  static final lightThemeMode = ThemeData.light().copyWith(
    scaffoldBackgroundColor: Pallete.backgroundColorL,
    primaryColor: Pallete.maincolor,
    cardColor: Pallete.cardbgcolorL,
    canvasColor: Pallete.iconcolorL,
    indicatorColor: Pallete.cardtext,
    dialogBackgroundColor: Colors.black,
    primaryColorLight: Pallete.cardtext1,
    hintColor: Pallete.getstartedcolor,
    hoverColor: Pallete.dashboardtitle,
    focusColor: Pallete.dashboardfont,
    disabledColor: Pallete.backbuttonbgL,
    dividerColor: Pallete.textFormFieldcolor,
    secondaryHeaderColor: Pallete.formheadlineL,
    highlightColor: Pallete.instaidcolor,
    iconTheme: const IconThemeData(color: Pallete.iconcolorL),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Pallete.textcolorforsellerL),
      bodyMedium: TextStyle(color: Pallete.textformfillL),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Pallete.backgroundColorL,
      iconTheme: IconThemeData(color: Pallete.iconcolorL),
      titleTextStyle: TextStyle(
        color: Pallete.textcolorforsellerL,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Pallete.maincolor,
        foregroundColor: Colors.white,
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Pallete.textformfillL,
      hintStyle: TextStyle(color: Pallete.formheadlineL),
      border: OutlineInputBorder(
        borderSide: BorderSide(color: Pallete.formheadlineL),
      ),
    ),
  );
}
