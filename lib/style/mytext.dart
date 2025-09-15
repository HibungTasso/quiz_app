import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Mytext extends StatelessWidget {
  const Mytext({required this.text, this.fontSize = 15, super.key});

  final String text;
  final double fontSize;

  @override
  Widget build(context) {
    return Text(
      text,
      style: GoogleFonts.lato(fontSize: fontSize, color: Colors.white),
      textAlign: TextAlign.center,
    );
  }
}
