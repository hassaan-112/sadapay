import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sadapay/res/colors/appColors.dart';
import 'package:sadapay/res/routes/routeNames.dart';
import '../../res/assets/icons.dart';
import '../../view_model/splashVM.dart';
import 'package:get/get.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  final splashVM = Get.put(SplashScreenViewMoodel());
  double turns = 0.0;
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 1), (Timer r) {
      if (mounted) {
        setState(() {
          turns += 1 / 4;
        });
      }
    }); // control animation
    Timer(Duration(seconds: 3), () {
      Get.toNamed(RouteName.pinEntry);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
              Image.asset(
                IconNames.sada,

                height: 120,
                // width: 70,
              ),
            Text(
              "SADA",
              style: Theme.of(context).textTheme.displayLarge!.copyWith(color: AppColors.white,fontWeight: FontWeight.w500,fontSize: 40),
            ),
            Text(
              "PAY",
              style: Theme.of(context).textTheme.displayLarge!.copyWith(color: AppColors.white,fontWeight: FontWeight.normal,fontSize: 40),
            ),
            // Text("Temp",style: GoogleFonts.poppins(fontSize: 20,fontWeight: FontWeight.bold),)
          ],
        ),
      ),
    );
  }
}
