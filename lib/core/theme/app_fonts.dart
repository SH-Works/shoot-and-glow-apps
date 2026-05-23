import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// App-wide ABeeZee typography via [google_fonts].
class AppFonts {
  AppFonts._();

  static String get family => GoogleFonts.aBeeZee().fontFamily!;

  static TextStyle aBeeZee({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      GoogleFonts.aBeeZee(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
}
