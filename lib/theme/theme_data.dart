import 'package:flutter/material.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    primarySwatch: Colors.deepOrange,
    scaffoldBackgroundColor: Colors.green[200],
    fontFamily: 'OpenSans-Regular',

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: const TextStyle(
          fontSize: 18,
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontFamily: 'OpenSans-Bold',
        ),
        backgroundColor: Colors.deepOrange,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
    ),

      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: Colors.blue,
        titleTextStyle: TextStyle(
          fontFamily: 'OpenSans-Regular',
          color: Colors.brown ,
          fontWeight: FontWeight.bold
        ),

        
      )

  );
}
