import 'package:flutter/material.dart';
import 'package:sadapay/view/moreScreen.dart';
import 'package:sadapay/view/paymentBottomSheet.dart';
import '../res/colors/appColors.dart';
import '../view_model/bottomNavVM.dart';
import 'package:get/get.dart';
import 'homeScreen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  @override
  Widget build(BuildContext context) {
    final navBarVM = Get.put(NavBarViewModel());
    List<Widget> pages = [HomeScreen(),HomeScreen(),MoreScreen()];

    return Scaffold(
      body: Obx(() => IndexedStack(index: navBarVM.index, children: pages)),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          onTap: (value) {
            if (value == 1) {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) => const PaymentBottomSheet(),
              );
            } else {
              navBarVM.setIndex(value);
            }
          },
          currentIndex: navBarVM.index,
          elevation: 4,

          backgroundColor: Color(0xffffffff),
          selectedItemColor: AppColors.primary,
          items: [

            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: "Personal",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.payments_outlined),
              label: "payment",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu),
              label: "More",
            ),

          ],
        ),
      ),
    );
  }
}
