import 'package:askor/Features/auth/presentation/manager/auth_cubit.dart';
import 'package:askor/Features/auth/presentation/view/forget_password_widgets/static_forget_password.dart';
import 'package:askor/Features/auth/presentation/view/sign_in_widgets/sign_in_button.dart';
import 'package:askor/Features/auth/presentation/view/verify_widgets/pin_input_verify_widget.dart';
import 'package:askor/Features/auth/presentation/view/verify_widgets/static_part_of_verify_widget.dart';
import 'package:askor/core/utils/app_router.dart';
import 'package:askor/core/utils/styles.dart';
import 'package:askor/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';

class BodyVerifyWidget extends StatelessWidget {
  BodyVerifyWidget({super.key});

  final _verifyKey = GlobalKey<FormState>();
  final pinController = TextEditingController();
  final newPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          children: [
            staticPartVerify(),
            Form(
              key: _verifyKey,
              child: Column(
                spacing: 1.h,
                children: [
                  buildPinput(pinController: pinController),

                  customTextFormField(
                    context,
                    isPasswordField: true,
                    controller: newPasswordController,
                    hintText: 'Enter your password',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 3.h),
            BlocConsumer<AuthCubit, AuthState>(
              builder: (context, state) {
                return customAuthElevatedButton(
                  onTap: () {
                    if (_verifyKey.currentState!.validate()) {
                      context.read<AuthCubit>().verifyOtpAndResetPassword(
                        newPassword: newPasswordController.text,
                        otp: pinController.text,
                      );

                    }
                  },
                  titleWidget:state is AuthLoading ?Center(
                    child: CircularProgressIndicator(

                      padding: EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 10,
                      ),

                      color: Colors.white,
                    ),
                  ):Text("Verify Code", style: Styles.textStyle14),
                );
              },
              listener: (context, state) {
               if (state is AuthFailure){
                 print(state.message);
                     ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.message)));}
                    else if (state is AuthPasswordReseted) {
                      GoRouter.of(context).go(AppRouter.kHomeView);
               };

              },
            ),
          ],
        ),
      ),
    );
  }
}
