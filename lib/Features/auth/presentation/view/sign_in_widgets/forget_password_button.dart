import 'package:askor/core/utils/app_router.dart';
import 'package:askor/core/widgets/text_utiles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

Widget forgetPasswordButton(context){
  return Container(
    alignment: AlignmentDirectional.centerEnd,
    child: InkWell(
      onTap: () {
        print("Forget Password");
        GoRouter.of(context).push(AppRouter.kForgetPasswordView);
      },
      child: TextUtils(text: "Forget Password ?"),
    ),
  );
}