import 'package:askor/Features/auth/presentation/view/verify_widgets/verify_body_widget.dart';
import 'package:flutter/material.dart';

class VerifyView extends StatelessWidget {
  const VerifyView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: BodyVerifyWidget(),
    );
  }
}
