import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:test_task/controllers/home_controller.dart';
import 'package:test_task/utils/constant/app_colors.dart';
import 'package:test_task/utils/constant/app_images.dart';
import 'package:test_task/utils/widget/calender_bottom_sheet.dart';
import 'package:test_task/utils/widget/calories_card_widget.dart';
import 'package:test_task/utils/widget/custom_container.dart';
import 'package:test_task/utils/widget/text_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            SizedBox(height: 15.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(Appicons.bellIcon),
                InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.transparent,
                      isScrollControlled: true,
                      isDismissible: true,
                      enableDrag: true,
                      builder: (_) => CalendarBottomSheet(),
                    );
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(Appicons.watchIcon),
                      SizedBox(width: 7.w),
                      TextWidget(
                        text: 'Week ${vm.weekOfMonth}/${vm.totalWeeksInMonth}',
                        color: AppColors.whiteColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(width: 4),

                      Icon(
                        Icons.arrow_drop_down,
                        color: AppColors.whiteColor,
                        size: 23.h,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 20.w),
              ],
            ),
            SizedBox(height: 20.h),
            _buildTodayHeader(vm),
            SizedBox(height: 20.h),
            WeekRowWidget(),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextWidget(
                  text: 'Workouts',
                  color: AppColors.whiteColor,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w700,
                ),
                Row(
                  children: [
                    Icon(
                      vm.isDayTime
                          ? Icons.wb_sunny_outlined
                          : Icons.nights_stay,
                      color: AppColors.whiteColor,
                      size: 22,
                    ),
                    SizedBox(width: 6.h),
                    TextWidget(
                      text: '9°',
                      color: AppColors.whiteColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 12.h),
            WorkoutCard(),
            SizedBox(height: 20.h),
            TextWidget(
              text: 'My Insights',

              color: AppColors.whiteColor,
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 10.sp),
            Row(
              children: [
                Expanded(
                  child: CaloriesCardWidget(
                    textOne: '550',
                    texttwo: 'Calories',
                    textthree: '1950 Remaining ',
                    isProgessTop: true,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: CaloriesCardWidget(
                    textOne: '75',
                    texttwo: 'kg',
                    textthree: '+1.6kg',
                    isProgress: TextWidget(
                      text: 'Weight',
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    isArrowIcon: Padding(
                      padding: EdgeInsets.only(right: 4.w),
                      child: CustomContainer(
                        borderRadius: 10000.r,
                        padding: EdgeInsets.all(2),
                        color: AppColors.greenColor.withOpacity(.4),
                        child: Icon(
                          Icons.arrow_outward_outlined,
                          color: AppColors.greenColor,
                          size: 15.h,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            HydrationCardWidget(),

            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTodayHeader(HomeViewModel vm) {
    final d = vm.selectedDate;

    final now = vm.now;
    final today = DateTime(now.year, now.month, now.day);
    final selected = DateTime(d.year, d.month, d.day);

    final diffDays = selected.difference(today).inDays;
    final monthName = _monthName(d.month);

    String prefix;
    if (diffDays == 0) {
      prefix = 'Today, ';
    } else if (diffDays == 1) {
      prefix = 'Tomorrow, ';
    } else if (diffDays == -1) {
      prefix = 'Yesterday, ';
    } else {
      prefix = '';
    }

    final dateText = '${d.day} $monthName ${d.year}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          text: prefix.isEmpty ? dateText : '$prefix$dateText',
          color: AppColors.whiteColor,
          fontSize: 17.sp,
          fontWeight: FontWeight.w700,
        ),
      ],
    );
  }
}

class WeekRowWidget extends StatelessWidget {
  const WeekRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
    final selectedDate = vm.selectedDate;
    final weekDays = vm.currentWeekDays;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: weekDays.map((date) {
            final bool isSelected =
                date.year == selectedDate.year &&
                date.month == selectedDate.month &&
                date.day == selectedDate.day;

            return Expanded(
              child: GestureDetector(
                onTap: () => vm.onDateSelected(date),
                child: Column(
                  children: [
                    TextWidget(
                      text: _weekdayShort(date.weekday),
                      color: AppColors.whiteColor,
                      fontSize: 12.sp,

                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: 10.h),
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.greenColor.withOpacity(.19)
                            : AppColors.greyBgColor,
                        shape: BoxShape.circle,
                        border: isSelected
                            ? Border.all(
                                color: const Color(0xFF00D48A),
                                width: 2,
                              )
                            : null,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${date.day}',
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    if (isSelected)
                      Container(
                        margin: EdgeInsets.only(top: 8.h),
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: AppColors.greenColor,
                          shape: BoxShape.circle,
                        ),
                      )
                    else
                      const SizedBox(height: 12),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 12.h),
        Container(
          width: 40.w,
          height: 6.h,
          decoration: BoxDecoration(
            color: const Color(0xFF2A2E3D),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class WorkoutCard extends StatelessWidget {
  const WorkoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
    final d = vm.selectedDate;
    final monthName = _monthName(d.month);

    return Row(
      children: [
        Container(
          width: 5.w,
          height: 84.h,

          decoration: BoxDecoration(
            color: AppColors.tealColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8.r),
              bottomLeft: Radius.circular(8.r),
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 84.h,
            decoration: BoxDecoration(
              color: AppColors.greyBgColor,

              borderRadius: BorderRadius.horizontal(
                right: Radius.circular(8.r),
              ),
            ),

            child: Row(
              children: [
                SizedBox(width: 10.w),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      text: '$monthName ${d.day} - 25m - 30m',
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.sp,
                    ),
                    SizedBox(height: 6.h),
                    TextWidget(
                      text: 'Upper Body',
                      color: AppColors.whiteColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),

                Spacer(),
                SvgPicture.asset(Appicons.forwardIcon),
                SizedBox(width: 10.w),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class HydrationCardWidget extends StatelessWidget {
  const HydrationCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();

    return CustomContainer(
      color: AppColors.greyBgColor,
      borderRadius: 10.r,

      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16).copyWith(top: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidget(
                        text: '${(vm.hydrationPercent * 100).round()}%',
                        color: AppColors.blueColor,
                        fontSize: 35.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(height: 20.h),
                      TextWidget(
                        text: 'Hydration',
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 4),
                      GestureDetector(
                        onTap: () => vm.addHydration(500),
                        child: TextWidget(
                          text: 'Log Now',
                          color: Colors.white54,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 140,
                    child: HydrationGraph(currentMl: 1),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 10.h),
            decoration: BoxDecoration(
              color: Color(0xFF1B3D45),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10.r),
                bottomRight: Radius.circular(10.r),
              ),
            ),
            child: Center(
              child: TextWidget(
                text: '500 ml added to water log',
                color: AppColors.whiteColor,
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HydrationGraph extends StatelessWidget {
  final double currentMl;

  const HydrationGraph({super.key, required this.currentMl});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      width: double.infinity,
      child: CustomPaint(painter: _HydrationGraphPainter(currentMl: currentMl)),
    );
  }
}

class _HydrationGraphPainter extends CustomPainter {
  final double currentMl;

  _HydrationGraphPainter({required this.currentMl});

  @override
  void paint(Canvas canvas, Size size) {
    const blue = Color(0xFF00A7FA);
    const tickDark = Color(0xFF1E3246);
    const lineGrey = Color(0xFF3A3C46);
    const textColor = Colors.white;

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    const double leftPadding = 40;
    const double rightPadding = 40;
    const double topPadding = 10;
    const double bottomPadding = 24;

    final double axisX = leftPadding;
    final double topY = topPadding;
    final double bottomY = size.height - bottomPadding;

    textPainter.text = TextSpan(
      text: '2 L',
      style: TextStyle(
        color: textColor,
        fontSize: 10.sp,
        fontWeight: FontWeight.w400,
      ),
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        leftPadding - textPainter.width - 12,
        topY - textPainter.height / 2,
      ),
    );

    textPainter.text = TextSpan(
      text: '0 L',
      style: TextStyle(
        color: textColor,
        fontSize: 10.sp,
        fontWeight: FontWeight.w400,
      ),
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        leftPadding - textPainter.width - 12,
        bottomY - textPainter.height / 2,
      ),
    );

    textPainter.text = TextSpan(
      text: '${currentMl.round()}ml',
      style: TextStyle(
        color: textColor,
        fontSize: 10.sp,
        fontWeight: FontWeight.w400,
      ),
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(size.width - rightPadding, bottomY - textPainter.height / 2),
    );

    final double verticalHeight = bottomY - topY;

    final List<double> majorLevels = [0.0, 0.5, 1.0];

    final List<double> minorLevels = [0.15, 0.3, 0.4, 0.6, 0.7, 0.85];

    for (final level in majorLevels) {
      final double y = bottomY - verticalHeight * level;

      final Rect rect = Rect.fromCenter(
        center: Offset(axisX + 16.w, y),
        width: 15.w,
        height: 4.h,
      );
      final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(5));
      final paint = Paint()..color = blue;
      canvas.drawRRect(rrect, paint);
    }

    final Paint minorPaint = Paint()
      ..color = tickDark
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3;

    for (final level in minorLevels) {
      final double y = bottomY - verticalHeight * level;
      canvas.drawLine(Offset(axisX + 18, y), Offset(axisX + 26, y), minorPaint);
    }

    final Rect bottomBlueRect = Rect.fromCenter(
      center: Offset(axisX + 16, bottomY),
      width: 15.w,
      height: 4.h,
    );
    final RRect bottomBlueRRect = RRect.fromRectAndRadius(
      bottomBlueRect,
      const Radius.circular(5),
    );
    canvas.drawRRect(bottomBlueRRect, Paint()..color = blue);

    final double lineStartX = axisX + 16 + 16;
    final double lineEndX = size.width - rightPadding - 16;

    final Paint linePaint = Paint()
      ..color = lineGrey
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(lineStartX, bottomY),
      Offset(lineEndX, bottomY),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _HydrationGraphPainter oldDelegate) {
    return oldDelegate.currentMl != currentMl;
  }
}

String _weekdayShort(int weekday) {
  switch (weekday) {
    case DateTime.monday:
      return 'M';
    case DateTime.tuesday:
      return 'TU';
    case DateTime.wednesday:
      return 'W';
    case DateTime.thursday:
      return 'TH';
    case DateTime.friday:
      return 'F';
    case DateTime.saturday:
      return 'SA';
    case DateTime.sunday:
      return 'SU';
    default:
      return '';
  }
}

String _monthName(int month) {
  const months = [
    '',
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return months[month];
}
