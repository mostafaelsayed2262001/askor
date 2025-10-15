import 'package:askor/Features/auth/presentation/view/forget_password_widgets/body_forget_password.dart';
import 'package:askor/Features/auth/presentation/view/forget_password_widgets/static_forget_password.dart';
import 'package:askor/Features/auth/presentation/view/sign_in_widgets/sign_in_button.dart';
import 'package:askor/core/const/constants.dart';
import 'package:askor/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';

class ForgetPasswordView extends StatelessWidget {
  ForgetPasswordView({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon: Icon(Icons.arrow_back_ios_new, color: kSecondaryColor),
        ),
        backgroundColor: kWhiteColor,
      ),
      body: BodyForgetPassword(),
    );
  }
}
