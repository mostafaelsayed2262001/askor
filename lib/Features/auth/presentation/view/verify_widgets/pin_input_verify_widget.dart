import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

Widget buildPinput({
  // required String correctPin,
  void Function(String)? onCompleted,
  void Function(String)? onChanged,
  required TextEditingController pinController,
}) {
  final defaultPinTheme = PinTheme(
    width: 56,
    height: 56,

    textStyle: const TextStyle(fontSize: 20, color: Colors.black),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey),
      borderRadius: BorderRadius.circular(10),
    ),
  );

  final errorPinTheme = defaultPinTheme.copyWith(
    decoration: BoxDecoration(
      color: Colors.red.shade50,
      border: Border.all(color: Colors.red),
      borderRadius: BorderRadius.circular(10),
    ),
  );

  return Pinput(
    length: 6,
    defaultPinTheme: defaultPinTheme,
    errorPinTheme: errorPinTheme,
    controller: pinController,
    onChanged: onChanged,
    validator: (value) {
      if (value?.length == 6) {
        print(value?.length);
        return null;
      } else {
        print(value?.length);
        return 'add 6 numbers';
      }
    },
    onCompleted: onCompleted,
    showCursor: true,
    errorTextStyle: TextStyle(color: Colors.red),
  );
}
