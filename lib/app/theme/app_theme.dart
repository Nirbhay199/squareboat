import 'package:flutter/material.dart';

final ThemeData theme = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.blue,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      hintStyle: TextStyle(color: Colors.black, fontSize: 18),
    ));
