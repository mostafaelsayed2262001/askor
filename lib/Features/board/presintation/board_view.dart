import 'package:askor/Features/board/presintation/widget/page_model.dart';
import 'package:askor/Features/board/presintation/widget/pages_list.dart';
import 'package:askor/core/const/constants.dart';
import 'package:askor/core/const/images_path.dart';
import 'package:askor/core/utils/app_router.dart';
import 'package:askor/core/utils/assets.dart';
import 'package:askor/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:sizer/sizer.dart';

class BoardView extends StatelessWidget {
  const BoardView({super.key});

  @override
  Widget build(BuildContext context) {
    print("BoardView");
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 10.h),
        child: IntroductionScreen(
          pages: listOfPages(),
          showSkipButton: true,

          skip: Text(
            "Skip",
            style: Styles.textStyle18,
          ),
          next: Text(
            "Next",
            style: Styles.textStyle18,
          ),
          done: Text(
            "LOG IN",
            style: Styles.textStyle18,
          ),
          onDone: () {
            // On Done button pressed
            GoRouter.of(context).go(AppRouter.kSignInView);
          },
          onSkip: () {
            GoRouter.of(context).go(AppRouter.kSignInView);
          },

          dotsDecorator: DotsDecorator(
            size: const Size.square(10.0),
            activeSize: const Size(20.0, 10.0),
            activeColor: kSecondaryColor,
            color: Colors.black26,
            spacing: const EdgeInsets.symmetric(horizontal: 3.0),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25.0),
            ),
          ),
        ),
      ),
    );
  }
}
