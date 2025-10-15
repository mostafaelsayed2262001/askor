import 'package:askor/core/const/constants.dart';
import 'package:askor/core/widgets/text_utiles.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

Widget cardButtonHomeWidget({void Function()? onTap,required String title,required IconData icon}){
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: 45.w,
      height: 30.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kSecondaryColor),
      ),
     child: Column(mainAxisAlignment: MainAxisAlignment.center,
       children: [

       Icon(icon,size: 40.sp,color: kSecondaryColor,),
       TextUtils(text: title,fontWeight: FontWeight.bold,fontSize: 20.sp,)
     ],),
    ),
  );
}