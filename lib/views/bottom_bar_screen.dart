import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart' show SvgPicture;
import 'package:provider/provider.dart';
import 'package:test_task/controllers/home_controller.dart';
import 'package:test_task/utils/constant/app_colors.dart';
import 'package:test_task/utils/constant/app_images.dart' show Appicons;
import 'package:test_task/utils/widget/custom_container.dart';
import 'package:test_task/utils/widget/text_widget.dart' show TextWidget;
import 'package:test_task/views/home_screen.dart';
import 'package:test_task/views/mode_validation_screen.dart';
import 'package:test_task/views/training_calender_screen.dart';

class BottomBarScreen extends StatelessWidget {
  BottomBarScreen({super.key});

  List<Widget> pageList = [
    HomeScreen(),
    TrainingCalendarScreen(),
    MoodScreen(),
    Center(
      child: TextWidget(text: 'No Profile', color: AppColors.whiteColor),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomContainer(
        height: 76.h,
        width: double.infinity,
        color: AppColors.bgColor,
        child: Consumer<HomeViewModel>(
          builder: (context, vm, child) => Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(4, (index) {
              List<String> textList = ['Nutrition', "Plan", "Mood", "Profile"];
              List<String> iconList = [
                Appicons.btmOneIcon,
                Appicons.btmTwoIcon,
                Appicons.btmThreeIcon,
                Appicons.btmFourIcon,
              ];

              return InkWell(
                onTap: () {
                  vm.updateBottomBarIndex(index);
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      iconList[index],

                      color: vm.btmIndex == index
                          ? AppColors.whiteColor
                          : AppColors.whiteColor.withOpacity(.3),
                    ),
                    SizedBox(height: 7.h),
                    TextWidget(
                      text: textList[index],

                      color: vm.btmIndex == index
                          ? AppColors.whiteColor
                          : AppColors.whiteColor.withOpacity(.3),
                      fontSize: 12.sp,
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
      backgroundColor: AppColors.bgColor,
      body: Consumer<HomeViewModel>(
        builder: (context, value, child) => pageList[value.btmIndex],
      ),
    );
  }
}
