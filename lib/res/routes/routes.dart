
import 'package:get/get.dart';
import 'package:sadapay/res/routes/routeNames.dart';
import 'package:sadapay/view/bottomNav.dart';
import 'package:sadapay/view/cardDetail.dart';

import '../../view/pinEntry.dart';
import '../../view/splashScreen.dart';

class AppRoutes {
  static appRoutes() => [
    GetPage(name: RouteName.splashScreen, page: () { return Splashscreen(); }, transition: Transition.fadeIn,transitionDuration: Duration(seconds: 3)),
    GetPage(name: RouteName.bottomNav, page: () { return BottomNavBar(); }, transition: Transition.fadeIn,transitionDuration: Duration(milliseconds: 300)),
    GetPage(name: RouteName.cardDetail, page: () { return CardDetail(); }, transition: Transition.fadeIn,transitionDuration: Duration(milliseconds: 300)),
    GetPage(name: RouteName.pinEntry, page: () { return PinEntryScreen(); }, transition: Transition.fadeIn,transitionDuration: Duration(milliseconds: 300)),
  ];
}
