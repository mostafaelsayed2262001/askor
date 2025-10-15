import 'package:askor/core/const/constants.dart';
import 'package:askor/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

Widget customAuthElevatedButton({required void Function()? onTap,required Widget titleWidget}){
  return Container(
    alignment: AlignmentDirectional.bottomEnd,
    child: ElevatedButton(
      onPressed: onTap,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(
          kSecondaryColor,
        ),
        fixedSize: WidgetStatePropertyAll(Size(40.w, 5.h)),
      ),
      child: titleWidget,
    ),
  );
}