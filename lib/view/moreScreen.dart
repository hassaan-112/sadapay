import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sadapay/res/colors/appColors.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xfff2f6f7),

        body:SafeArea(
          child: SingleChildScrollView(
            child: Column(
            
              children: [
                30.h.verticalSpace,
                Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    height: 80,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(20),
            
            
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(radius: 25,backgroundColor: Colors.tealAccent.withValues(alpha: .3),child: Icon(Icons.person,color: Colors.teal.withValues(alpha: .8),size: 30,),),
                        20.w.horizontalSpace,
                        Text("Muhammad Hassaan",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 18,fontWeight: FontWeight.w600),),
                      ],
                    )
                ),
                20.h.verticalSpace,
                Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    height: 170,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(20),
            
            
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Limit",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.textLightBlack,fontSize: 19,fontWeight: FontWeight.w400),),
                        Row(
                          children: [
                            Text("Incoming",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 20,fontWeight: FontWeight.w600),),
                            Spacer(),
                            Text("Rs. 397,000 left",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.primary,fontSize: 18,fontWeight: FontWeight.w800),),
                          ],
                        ),
                        5.h.verticalSpace,
                        Container(height:9.h,width: double.infinity,decoration: BoxDecoration(color: AppColors.primary,borderRadius: BorderRadius.circular(10)),),
                          20.h.verticalSpace,
                        Text("Your Rs. 400k monthly limit resets on the 1st of next month",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.textLightBlack,fontSize: 16,fontWeight: FontWeight.w400),)
            
                      ],
                    )
                ),
                20.h.verticalSpace,
                Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    height: 130,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(20),
            
                ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Documents",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.textLightBlack,fontSize: 19,fontWeight: FontWeight.w400),),
                      20.h.verticalSpace,
                      Row(children: [
                        CircleAvatar(radius: 25,backgroundColor: AppColors.primary.withValues(alpha: .2),child: Icon(Icons.file_copy_outlined,color: AppColors.primary,size: 30,),),
                        20.w.horizontalSpace,
                        Text("Account statement",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 20,fontWeight: FontWeight.w600),),
                        Spacer(),
                        Icon(Icons.arrow_forward_ios_outlined,color: AppColors.textLightBlack,size: 25,)
            
                      ],)
                  ]
                  )
                ),
                20.h.verticalSpace,
                Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    height: 80,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(20),
            
                ),
            
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        CircleAvatar(radius: 23,backgroundColor: AppColors.primary.withValues(alpha: .2),child: Icon(Icons.help_outline,color: AppColors.primary,size: 30,),),
                        20.w.horizontalSpace,
                        Text("Help center",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 20,fontWeight: FontWeight.w600),),
                        Spacer(),
                      ],)
                  ]
                  )
                ),
                20.h.verticalSpace,
                Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    height: 268,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(20),
            
                    ),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("info",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.textLightBlack,fontSize: 19,fontWeight: FontWeight.w400),),
                          20.h.verticalSpace,
                          Row(children: [
                            CircleAvatar(radius: 25,backgroundColor: AppColors.primary.withValues(alpha: .2),child: Icon(Icons.privacy_tip_outlined,color: AppColors.primary,size: 30,),),
                            20.w.horizontalSpace,
                            Text("Privacy policy",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 20,fontWeight: FontWeight.w600),),
                            Spacer(),
            
                          ],),
                          20.h.verticalSpace,
                          Row(children: [
                            CircleAvatar(radius: 25,backgroundColor: AppColors.primary.withValues(alpha: .2),child: Icon(Icons.file_present,color: AppColors.primary,size: 30,),),
                            20.w.horizontalSpace,
                            Text("Terms & conditions",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 20,fontWeight: FontWeight.w600),),
                            Spacer(),
                          ],),
                          20.h.verticalSpace,
                          Row(children: [
                            CircleAvatar(radius: 25,backgroundColor: AppColors.primary.withValues(alpha: .2),child: Icon(Icons.calendar_month,color: AppColors.primary,size: 30,),),
                            20.w.horizontalSpace,
                            Text("Schedule of charges",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 20,fontWeight: FontWeight.w600),),
                            Spacer(),
                          ],),

                        ]
                    )
                ),
                20.h.verticalSpace,
                Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    height: 80,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(20),

                    ),

                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            CircleAvatar(radius: 23,backgroundColor: AppColors.primary.withValues(alpha: .2),child: Icon(Icons.mobile_screen_share_outlined,color: AppColors.primary,size: 30,),),
                            20.w.horizontalSpace,
                            Text("Manage devices",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 20,fontWeight: FontWeight.w600),),
                            Spacer(),
                            Icon(Icons.arrow_forward_ios_outlined,color: AppColors.textLightBlack,size: 25,)
                          ],)
                        ]
                    )
                ),
                20.h.verticalSpace,
                Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    height: 80,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(20),

                    ),

                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            CircleAvatar(radius: 23,backgroundColor: AppColors.primary.withValues(alpha: .2),child: Icon(Icons.logout,color: AppColors.primary,size: 30,),),
                            20.w.horizontalSpace,
                            Text("Logout",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black,fontSize: 20,fontWeight: FontWeight.w600),),
                            Spacer(),
                          ],)
                        ]
                    )
                ),
                50.h.verticalSpace,
                Center(
                  child:Text("Developed for 🇵🇰 with ❤️ by 🌍",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.textLightBlack,fontSize: 16,fontWeight: FontWeight.w400),),

                ),
                3.h.verticalSpace,
                Center(
                  child: Text("Version 1.0.0",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.textLightBlack,fontSize: 16,fontWeight: FontWeight.w400),),
                ),
                40.h.verticalSpace
              ],
            ),
          ),
        )
    );
  }
}
