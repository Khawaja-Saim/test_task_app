import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:test_task/utils/constant/app_colors.dart';

import 'package:test_task/utils/widget/custom_container.dart';
import 'package:test_task/utils/widget/text_widget.dart';

class CaloriesCardWidget extends StatelessWidget {
  final String textOne;
  final String texttwo;
  final String textthree;
  final Widget? isProgress;
  final Widget? isArrowIcon;
  final VoidCallback? ontap;
  final bool? isProgessTop;
  const CaloriesCardWidget({
    required this.textOne,
    required this.texttwo,
    required this.textthree,
    this.isProgress,
    this.isArrowIcon,
    this.ontap,
    this.isProgessTop,
  });

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      color: AppColors.greyBgColor,
      padding: EdgeInsets.all(8),
      borderRadius: 10.r,
      height: 151.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextWidget(
                text: textOne,
                color: AppColors.whiteColor,
                fontSize: 30.sp,
                fontWeight: FontWeight.w700,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(width: 5.w),
              Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: TextWidget(
                  text: texttwo,
                  color: Colors.white,
                  fontSize: 14.sp,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          SizedBox(height: 4.h),
          Row(
            children: [
              isArrowIcon ?? SizedBox(),
              TextWidget(
                text: textthree,
                color: Colors.white54,
                fontSize: 10.sp,
              ),
            ],
          ),
          Spacer(),
          isProgessTop == true
              ? Row(
                  children: const [
                    Text(
                      '0',
                      style: TextStyle(color: Colors.white38, fontSize: 10),
                    ),
                    Spacer(),
                    Text(
                      '2500',
                      style: TextStyle(color: Colors.white38, fontSize: 10),
                    ),
                  ],
                )
              : SizedBox(),
          SizedBox(height: 7.h),

          isProgress ??
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: Stack(
                  children: [
                    CustomContainer(color: AppColors.greyColor, height: 6.h),
                    Container(
                      height: 6.h,
                      decoration: BoxDecoration(color: AppColors.whiteColor),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final progress = 550 / 2500;
                          return Stack(
                            children: [
                              Container(
                                width: constraints.maxWidth * progress,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xff7BBDE2),
                                      Color(0xfff69C0B1),
                                      Color(0xff60C198),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
          SizedBox(height: 5.h),
        ],
      ),
    );
  }
}
