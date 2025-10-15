import 'package:askor/Features/auth/presentation/manager/auth_cubit.dart';
import 'package:askor/Features/auth/presentation/view/sign_in_widgets/forget_password_button.dart';
import 'package:askor/Features/auth/presentation/view/sign_in_widgets/sign_up_button.dart';
import 'package:askor/core/utils/app_router.dart';
import 'package:askor/core/utils/styles.dart';
import 'package:askor/core/widgets/custom_text_form_field.dart';
import 'package:askor/Features/auth/presentation/view/sign_in_widgets/sign_in_button.dart';
import 'package:askor/Features/auth/presentation/view/sign_in_widgets/static_part_login.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:askor/Features/auth/presentation/manager/auth_cubit.dart'
    as authstate;

class SignInView extends StatelessWidget {
  SignInView({super.key});

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                staticPartLogin(),
                customTextFormField(
                  context,
                  controller: _emailController,
                  hintText: 'Enter your email',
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
                SizedBox(height: 2.h),
                customTextFormField(
                  context,
                  isPasswordField: true,
                  controller: _passwordController,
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
                SizedBox(height: 0.5.h),
                forgetPasswordButton(context),
                SizedBox(height: 1.h),
                //Bloc for login button
                BlocConsumer<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is AuthFailure) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } else if (state is AuthSuccess) {
                      GoRouter.of(context).go(AppRouter.kHomeView);
                    }
                  },
                  builder: (BuildContext context, AuthState state) =>customAuthElevatedButton(
                    onTap: () async {

                      if (_formKey.currentState!.validate()) {
                        // bool x=
                        await BlocProvider.of<AuthCubit>(context).signIn(
                          email: _emailController.text,
                          password: _passwordController.text,
                        );
                        // x? GoRouter.of(context).go(AppRouter.kHomeView):null;
                      }
                    },
                    titleWidget:state is AuthLoading ?Center(
                      child: CircularProgressIndicator(



                        color: Colors.white,
                      ),
                    ): Text("SIGN IN", style: Styles.textStyle14),
                  ),
                ),
                SizedBox(height: 5.h),
                SignUpButton(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
