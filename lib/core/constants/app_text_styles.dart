import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';


class AppTextStyles {
  AppTextStyles._();

  static TextStyle display({double size = 24, Color color = AppColors.ink}) =>
      GoogleFonts.lora(
        fontSize: size,
        fontWeight: FontWeight.w500,
        color: color,
        height: 1.3,
      );

  static TextStyle body({double size = 14, Color color = AppColors.ink, FontWeight weight = FontWeight.normal}) =>
      GoogleFonts.inter(fontSize: size, color: color, fontWeight: weight);

  static TextStyle label({double size = 12, Color color = AppColors.inkSoft}) =>
      GoogleFonts.inter(
        fontSize: size,
        color: color,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.0,
      );
}