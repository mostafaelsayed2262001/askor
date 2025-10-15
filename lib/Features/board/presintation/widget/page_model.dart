import 'package:askor/core/const/constants.dart';
import 'package:askor/core/utils/assets.dart';
import 'package:askor/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:sizer/sizer.dart';

PageViewModel customPageModel({required String title ,required String body,required String image}){
  return PageViewModel(
    decoration: PageDecoration(
      titleTextStyle: Styles.textStyle20,
      bodyTextStyle: Styles.textStyle15,
    ),
    title: title,
    body:
    body,
    image: SvgPicture.asset(

      image,
      // colorFilter: const ColorFilter.mode(Colors.red, BlendMode.srcIn),
      semanticsLabel: 'Red dash paths',
    ),
  );
}