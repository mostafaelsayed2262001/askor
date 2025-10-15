import 'package:askor/Features/auth/presentation/manager/auth_cubit.dart';
import 'package:askor/core/const/constants.dart';
import 'package:askor/core/utils/assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

Widget customTextFormField(
  context, {
  required TextEditingController controller,
  required String hintText,
  required String? Function(String?) validator,
  bool isPasswordField = false,
}) {
  return BlocBuilder<AuthCubit, AuthState>(
    builder: (context, state) {
      return TextFormField(
        controller: controller,
        keyboardType: TextInputType.emailAddress,
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),

        obscureText: isPasswordField?BlocProvider.of<AuthCubit>(context).isSecure:false,
        decoration: InputDecoration(
          suffixIcon:
              isPasswordField
                  ? GestureDetector(
                    onTap: () {
                      BlocProvider.of<AuthCubit>(context).secureIcon();
                      print(BlocProvider.of<AuthCubit>(context).isSecure);
                    },
                    child: Container(
                      padding: EdgeInsets.all(12),
                      child: SvgPicture.asset(
                        BlocProvider.of<AuthCubit>(context).isSecure
                            ? AssetsData.hideEye
                            : AssetsData.showEye,
                        color: Colors.grey,
                      ),
                    ),
                  )
                  : null,
          hintText: hintText,

          hintStyle: const TextStyle(color: Colors.grey),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: kSecondaryColor, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
        ),
        validator: validator,
      );
    },
  );
}
