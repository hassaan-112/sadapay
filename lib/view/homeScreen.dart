import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sadapay/res/assets/icons.dart';
import 'package:sadapay/res/colors/appColors.dart';
import 'package:sadapay/res/routes/routeNames.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff2f6f7),

      body:SafeArea(
        child: Column(
          children: [
            30.h.verticalSpace,
            Row(
            children: [
              20.w.horizontalSpace,
              GestureDetector(
                onTap: (){
                  Get.toNamed(RouteName.cardDetail);
                },
                child: Container(height: 290,width: 215,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xff09dbb6)
                ),
                child:Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Current balance",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.white),),
                    20.h.verticalSpace,
                    Text("Rs. 15",style: Theme.of(context).textTheme.displayLarge!.copyWith(color: AppColors.white,letterSpacing: 1.3,fontWeight: FontWeight.w700,fontSize: 25)),
                    Spacer(),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [SvgPicture.asset(IconNames.masterr,height: 35,),Icon(Icons.arrow_forward,color: AppColors.white)],)
                  ],
                )
                ),
              ),
              10.w.horizontalSpace,

              Column(
                children: [
                  GestureDetector(
                    onTap: (){
                      Get.toNamed(RouteName.pinEntry);
                    },
                    child: Container(height: 140,width: 145,
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0xff1da4f3)
                      ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.arrow_downward,color: AppColors.white,size: 25,),
                        Spacer(),
                        Text("Load\nMoney",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.white,fontSize: 18,fontWeight: FontWeight.w600),)
                      ],
                    )
                    ),
                  ),
                  10.verticalSpace,
                  Container(height: 140,width: 145,
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.primary
                    ),
                  child:
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.end,children: [Transform.rotate(angle:0.9,
                          child: Icon(Icons.arrow_upward,color: AppColors.white,size: 25,)),],),
                          Spacer(),
                          Text("Send &\nRequest",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.white,fontSize: 18,fontWeight: FontWeight.w600),)
                          ]

                      )
                  ),
                ],
              ),
              20.w.horizontalSpace,

            ],
          ),
          30.h.verticalSpace,
            Container(
              padding: EdgeInsets.all(15),
              margin: EdgeInsets.symmetric(horizontal: 20),
              height: 110,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.circular(20),


              ),
              child: Column(
                children: [
                  Row(children: [
                    Text("Transactions",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.textLightBlack,fontSize: 16,fontWeight: FontWeight.w400),),
                    Spacer(),
                    Text("See all",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.primary,fontSize: 16,fontWeight: FontWeight.w600),)
                  ],),
                  8.h.verticalSpace,
                  Row(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 40,width: 40,decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: .1),borderRadius: BorderRadius.circular(10)),child: Transform.rotate(angle:5.5,child: Icon(Icons.arrow_forward,color: AppColors.primary,size: 25,))),
                      10.w.horizontalSpace,
                      Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [Text("Muhammad Hassaan",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 18,fontWeight: FontWeight.w600),),
                        Text("4:20 PM",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.textLightBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                        ],
                      ),
                      Spacer(),
                      Text("Rs. 50",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 18,fontWeight: FontWeight.w600),),
                    ],
                  ),

                ],
              )
            )
          ],
        ),
      )
    );
  }
}
