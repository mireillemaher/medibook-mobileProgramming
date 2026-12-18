import 'package:flutter/material.dart';

ThemeData buildTheme() {
  const primary = Color(0xFF00897B);
  const background = Color(0xFFF5F5F5);

  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      surface: Colors.white,
    ),
