

import 'package:askor/core/const/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

abstract class Styles {
  static TextStyle textStyle30 = GoogleFonts.tinos(
      fontSize: 30.sp,
      fontWeight: FontWeight.w900,

      letterSpacing: 1.2,
      color: kWhiteColor
  );
  static TextStyle textStyle20 = GoogleFonts.tinos(
      fontSize: 22.sp,
      fontWeight: FontWeight.bold,
      color: kSecondaryColor
  );
  static  TextStyle textStyle18 = GoogleFonts.tinos(
    fontSize: 18.sp,
    fontWeight: FontWeight.bold,
      color: kSecondaryColor
  );

  static TextStyle textStyle15 = GoogleFonts.tinos(
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
      color: kBlackColor

  );
  static  TextStyle textStyle14 = GoogleFonts.tinos(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: kWhiteColor
  );


}

const TextStyle textStyle = TextStyle();
