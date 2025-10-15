import 'package:askor/Features/auth/presentation/manager/auth_cubit.dart';
import 'package:askor/Features/auth/presentation/view/forget_password_widgets/static_forget_password.dart';
import 'package:askor/Features/auth/presentation/view/sign_in_widgets/sign_in_button.dart';
import 'package:askor/core/utils/app_router.dart';
import 'package:askor/core/utils/styles.dart';
import 'package:askor/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';

class BodyForgetPassword extends StatelessWidget {
  BodyForgetPassword({super.key});

  final _forgetKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          children: [
            staticForgetPassword(),
            Form(
              key: _forgetKey,
              child: customTextFormField(
                context,
                controller: context.watch<AuthCubit>().emailverify,
                hintText: "enter your email",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$',
                  ).hasMatch(value)) {
                    return 'Enter a valid email address';
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 3.h),
            BlocConsumer<AuthCubit, AuthState>(
              builder: (BuildContext context, AuthState state) {
                return customAuthElevatedButton(
                  onTap: () async {
                    if (_forgetKey.currentState!.validate()) {
                      await BlocProvider.of<AuthCubit>(context).forgetPassword(
                        // emailController.text.trim(),
                      );
                    }
                  },
                  titleWidget:
                      state is AuthLoading
                          ? Center(
                            child: CircularProgressIndicator(

                              padding: EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 10,
                              ),

                              color: Colors.white,
                            ),
                          )
                          : Text("Send Code", style: Styles.textStyle14),
                );
              },
              listener: (BuildContext context, AuthState state) {
                if (state is AuthFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else if (state is AuthPasswordResetEmailSent) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Password reset email sent"),
                      backgroundColor: Colors.grey,
                    ),
                  );
                  GoRouter.of(context).push(AppRouter.kVerifyView);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
