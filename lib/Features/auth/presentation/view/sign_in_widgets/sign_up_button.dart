import 'package:askor/core/const/constants.dart';
import 'package:askor/core/utils/app_router.dart';
import 'package:askor/core/widgets/text_utiles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

Widget SignUpButton(context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      TextUtils(
        text: "you didn't have account ?",
        color: kBlackColor,
        fontSize: 15,
      ),
      InkWell(
        onTap: () {
          GoRouter.of(context).push(AppRouter.kSignUpView);
        },
        child: TextUtils(text: "Sign Up", fontSize: 15),
      ),
    ],
  );
}
