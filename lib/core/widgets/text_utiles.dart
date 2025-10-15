import 'package:askor/core/const/constants.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';


class TextUtils extends StatelessWidget {
  final String text;
  final FontWeight? fontWeight;
  final double? fontSize;
  final Color? color;
  final TextDecoration? underline;
  final TextOverflow? overFlow;
  final int? maxLines;

  const TextUtils({required this.text,
    this.fontWeight,
    this.fontSize,
    this.color,
    this.underline,
    this.overFlow,
    this.maxLines,
    Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines ,
      style: GoogleFonts.tinos(
        textStyle: TextStyle(
            decoration: underline,
            fontSize: fontSize ?? 14.sp,
            fontWeight: fontWeight ?? FontWeight.normal,
            color: color ?? kSecondaryColor,
            overflow: TextOverflow.ellipsis),
      ),
    );
  }
}
