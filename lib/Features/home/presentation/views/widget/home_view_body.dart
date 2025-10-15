import 'package:askor/Features/home/presentation/views/widget/home_card_button_widget.dart';
import 'package:askor/Features/home/presentation/views/widget/home_static_welocme_widget.dart';
import 'package:askor/core/const/constants.dart';
import 'package:askor/core/widgets/custom_text_form_field.dart';
import 'package:askor/core/widgets/text_utiles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        staticWelocmeHomeWidget(),
        Container(
          padding: EdgeInsets.all(3.w),
          child: Row(
            children: [
              cardButtonHomeWidget(
                title: "Charge",
                icon: Icons.electric_bolt_outlined,
                onTap: () {},
              ),
              Spacer(),
              cardButtonHomeWidget(
                title: "Bills",
                icon: Icons.paid_outlined,
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}
