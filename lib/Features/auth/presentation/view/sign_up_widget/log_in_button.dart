import 'package:askor/core/const/constants.dart';
import 'package:askor/core/utils/app_router.dart';
import 'package:askor/core/widgets/text_utiles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

Widget SignInButton(context){
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      TextUtils(
        text: "you  have account ?",
        color: kBlackColor,
        fontSize: 15,
      ),
      InkWell(onTap: () {
        GoRouter.of(context).push(AppRouter.kSignInView);
      }, child: TextUtils(text: "Sign In",fontSize: 15,)),
    ],
  );
}