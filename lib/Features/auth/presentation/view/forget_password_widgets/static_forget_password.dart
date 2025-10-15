
import 'package:askor/core/utils/assets.dart';
import 'package:askor/core/widgets/text_utiles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

Widget staticForgetPassword() {
  return Column(
    children: [
      SizedBox(height: 4.h),
      SizedBox(
        height: 30.h,

        width: double.infinity,
        child: SvgPicture.asset(AssetsData.forgetPasswordImage),
      ),
      Container(
        alignment: AlignmentDirectional.centerStart,
        child: TextUtils(
          text: "Forget Password",
          fontSize: 22.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(height: 3.h),
    ],
  );
}
