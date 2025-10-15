import 'package:askor/Features/board/presintation/widget/page_model.dart';
import 'package:askor/core/utils/assets.dart';
import 'package:introduction_screen/introduction_screen.dart';

List<PageViewModel>? listOfPages(){
  return [
    customPageModel(
      title: "Learn as you go",
      body:
      'Download the Stockpile app and master the market with our mini-lesson.',
      image: AssetsData.boardEelectricCar,
    ),
    customPageModel(
      title: "Fractional shares",
      body:
      'Instead of having to buy an entire share, invest any amount you want.',
      image: AssetsData.boardWorld,
    ), customPageModel(
      title: "Kids and teens",
      body:
      'Kids and teens can track their stocks 24/7 and place trades that you approve.',
      image: AssetsData.boardInstallCar,
    ),


  ];
}