import 'package:askor/core/const/constants.dart';
import 'package:askor/core/widgets/text_utiles.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

Widget staticWelocmeHomeWidget(){
  return Container(
    padding: EdgeInsets.symmetric(horizontal:5.w,vertical: 1.h),
    height: 20.h,
    width: double.infinity,
    decoration: BoxDecoration(
      color: kSecondaryColor,
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(20),
        bottomRight: Radius.circular(20),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextUtils(
          text: "Welcome",
          fontWeight: FontWeight.bold,
          fontSize: 25.sp,
          color: kWhiteColor,
        ),
        TextUtils(
          text: "Mostafa Soliman. 😊",
          fontWeight: FontWeight.bold,
          fontSize: 20.sp,
          color: kWhiteColor,
        ),

      ],
    ),
  );
}