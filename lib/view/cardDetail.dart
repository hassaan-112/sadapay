import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sadapay/res/assets/icons.dart';

import '../res/colors/appColors.dart';
class CardDetail extends StatefulWidget {
  const CardDetail({super.key});

  @override
  State<CardDetail> createState() => _CardDetailState();
}

class _CardDetailState extends State<CardDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparent,shadowColor: AppColors.transparent,
        centerTitle: true,
        leading: IconButton(onPressed: (){Get.back();}, icon: Icon(Icons.arrow_back,color: AppColors.black,size: 30,),),
        title: Text("My card",style: Theme.of(context).textTheme.titleLarge!.copyWith(color: AppColors.black, fontWeight: FontWeight.w600,fontSize: 22),),),
      body:Column(
        crossAxisAlignment:CrossAxisAlignment.center,

        children: [
          50.h.verticalSpace,
          Center(child: CardContainer()),
          30.h.verticalSpace,
          ListTile(
            leading: SvgPicture.asset(IconNames.snow,height: 40,),
            title: Text("Freeze Card",style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600,fontSize: 18)),
            subtitle: Text("Lock this card temporarily.",style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w500,color: AppColors.textLightBlack,fontSize: 16,)),
            trailing: Icon(Icons.arrow_forward_ios,color: AppColors.textLightBlack,size: 20,),
            onTap: () {},
          )
        ],
      ),
    );
  }
}

class CardContainer extends StatelessWidget {
  const CardContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: 225,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xfff2f6f7),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 11,
            offset: const Offset(0, 9),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Icon placeholder
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Image.asset(IconNames.sadaa,height: 70,),
                  Text(
                    "Virtual",
                    style:Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: Colors.black54,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Text(
                "• • • •\n• • • •\n• • • •\n5385",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.3,
                  color: AppColors.textLightBlack,
                ),
              ),

            ],
          ),

          const SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("Exp date  • • /• •", style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.textLightBlack,fontSize: 17,fontWeight: FontWeight.w500)),
                  const SizedBox(height: 5),
                  Text("CVC  • • •",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.textLightBlack,fontSize: 17,fontWeight: FontWeight.w500)),

                ],
              ),
            ],
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff849199),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {},
                child:  Text("View", style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w500)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff849199),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {},
                child:  Text("Copy", style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w500)),
              ),
            ],
          )
        ],
      ),
    );
  }
}
