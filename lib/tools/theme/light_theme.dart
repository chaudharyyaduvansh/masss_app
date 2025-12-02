
import 'package:flutter/material.dart';

ThemeData light = ThemeData(
  fontFamily: 'Roboto',
  scaffoldBackgroundColor: Colors.white,
  primaryColorDark: Color(0xFF093734),// app bar background color
  primaryColor: Color(0xFF42BA77),
  primaryColorLight: Color(0xFF42BA77).withOpacity(0.2),
  secondaryHeaderColor: Color(0xFF093734).withOpacity(0.8), // button color and devider
  focusColor: Colors.black, // text color
  hoverColor: Colors.red,
  indicatorColor: Color(0xFF093734),
  highlightColor: Colors.white, // common color white
  disabledColor: Colors.grey,// common grey color
  shadowColor: Colors.white,

  // canvasColor: const Color.fromRGBO(238, 238, 238, 1),
  //
  // unselectedWidgetColor: Colors.grey.shade300,
  // hintColor: Colors.grey.shade600,




  // fontFamily: 'Noto-Kufi',
  // primaryColor: const Color(0xFF093734),
  //
  // secondaryHeaderColor:  const Color(0xFF093734).withOpacity(0.4),
  // disabledColor: const Color(0xFFA0A4A8),
  // brightness: Brightness.light,
  // hintColor: const Color(0xFF9F9F9F),
  // cardColor: Colors.white,
  // textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: const Color(
  //     0xFF237FB0))),
  // colorScheme: const ColorScheme.light(primary: Color(0xFF237FB0), secondary: Color(
  //     0xFF237FB0)).copyWith(error: const Color(0xFFE84D4F)),
  // popupMenuTheme: const PopupMenuThemeData(color: Colors.white, surfaceTintColor: Colors.white),
  // dialogTheme: const DialogTheme(surfaceTintColor: Colors.white),
  // floatingActionButtonTheme: FloatingActionButtonThemeData(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(500))),
  // bottomAppBarTheme: const BottomAppBarTheme(color: Colors.white, height: 60, padding: EdgeInsets.symmetric(vertical: 5)),
  // dividerTheme: const DividerThemeData(thickness: 0.2, color: Color(0xFFA0A4A8)),
);