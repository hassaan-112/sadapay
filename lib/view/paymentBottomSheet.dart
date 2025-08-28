import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sadapay/res/colors/appColors.dart';

class PaymentBottomSheet extends StatelessWidget {
  const PaymentBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 20.h,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              height: 5,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          20.h.verticalSpace,
          Text(
            "Payments",
            style: Theme.of(context)
                .textTheme
                .titleLarge!
                .copyWith(color: AppColors.black, fontWeight: FontWeight.w600,fontSize: 29),
          ),
          20.h.verticalSpace,
          ListTile(
            leading: CircleAvatar(radius:23,backgroundColor: AppColors.primary.withValues(alpha: .1),child: Icon(Icons.mobile_friendly_outlined,color: AppColors.primary,size: 30,),),
            title: Text("Mobile top up",style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600,fontSize: 18)),
            subtitle: Text("Instantly top up your mobile.",style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w500,color: AppColors.textLightBlack,fontSize: 16,)),
            onTap: () {},
          ),
          ListTile(
            leading: CircleAvatar(radius:23,backgroundColor: AppColors.primary.withValues(alpha: .1),child: Icon(Icons.currency_exchange,color: AppColors.primary,size: 30,),),
            title: Text("Bill & utilities",style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600,fontSize: 18),),
            subtitle: Text("Pay for your utilities.",style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w500,color: AppColors.textLightBlack,fontSize: 16,)),
            onTap: () {},
          ),
          ListTile(
            leading: CircleAvatar(radius:23,backgroundColor: AppColors.primary.withValues(alpha: .1),child: Icon(Icons.money,color: AppColors.primary,size: 30,),),
            title: Text("Money requests",style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600,fontSize: 18),),
            subtitle: Text("Review pending money requests.",style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w500,color: AppColors.textLightBlack,fontSize: 16,)),
            onTap: () {},
          ),
          20.h.verticalSpace,
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              minimumSize: Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => Navigator.pop(context),
            child: Text("Close", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
