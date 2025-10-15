import 'package:askor/core/utils/assets.dart';
import 'package:askor/core/widgets/text_utiles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

Widget staticPartSignUp(){
  return Column(children: [
    SizedBox(height: 10.h),
    SizedBox(
      height: 30.h,

      width: double.infinity,
      child: SvgPicture.asset(AssetsData.signUpImage),
    ),
    Container(
      alignment: AlignmentDirectional.centerStart,
      child: TextUtils(
        text: "SIGN UP ",
        fontSize: 22.sp,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 3.h),
  ],);
}