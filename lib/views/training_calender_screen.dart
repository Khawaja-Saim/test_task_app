import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import 'package:test_task/controllers/training_controller.dart';
import 'package:test_task/models/training_calender_model.dart';
import 'package:test_task/utils/constant/app_colors.dart';
import 'package:test_task/utils/constant/app_images.dart';
import 'package:test_task/utils/widget/custom_container.dart';
import 'package:test_task/utils/widget/text_widget.dart';

class TrainingCalendarScreen extends StatefulWidget {
  const TrainingCalendarScreen({Key? key}) : super(key: key);

  @override
  State<TrainingCalendarScreen> createState() => _TrainingCalendarScreenState();
}

class _TrainingCalendarScreenState extends State<TrainingCalendarScreen> {
  final ScrollController _scrollController = ScrollController();

  Timer? _autoScrollTimer;
  int _scrollDirection = 0;

  String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }

  String _weekdayShort(int weekday) {
    const map = {
      DateTime.monday: 'Mon',
      DateTime.tuesday: 'Tue',
      DateTime.wednesday: 'Wed',
      DateTime.thursday: 'Thu',
      DateTime.friday: 'Fri',
      DateTime.saturday: 'Sat',
      DateTime.sunday: 'Sun',
    };
    return map[weekday] ?? '';
  }

  @override
  void dispose() {
    _stopAutoScroll();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    if (!_scrollController.hasClients) return;

    final screenHeight = MediaQuery.of(context).size.height;
    final dy = details.globalPosition.dy;

    const edgeSize = 80.0;

    if (dy < edgeSize) {
      _startAutoScroll(-1);
    } else if (dy > screenHeight - edgeSize) {
      _startAutoScroll(1);
    } else {
      _startAutoScroll(0);
    }
  }

  void _startAutoScroll(int direction) {
    if (direction == _scrollDirection) return;

    _scrollDirection = direction;

    if (_scrollDirection == 0) {
      _stopAutoScroll();
      return;
    }

    if (_autoScrollTimer != null && _autoScrollTimer!.isActive) {
      return;
    }

    _autoScrollTimer = Timer.periodic(const Duration(milliseconds: 16), (_) {
      if (!_scrollController.hasClients || _scrollDirection == 0) {
        _stopAutoScroll();
        return;
      }

      final pos = _scrollController.position;
      const scrollStep = 10.0;

      double newOffset =
          _scrollController.offset + _scrollDirection * scrollStep;

      if (newOffset <= pos.minScrollExtent) {
        newOffset = pos.minScrollExtent;
      } else if (newOffset >= pos.maxScrollExtent) {
        newOffset = pos.maxScrollExtent;
      }

      if (newOffset == _scrollController.offset) {
        _stopAutoScroll();
        return;
      }

      _scrollController.jumpTo(newOffset);
    });
  }

  void _stopAutoScroll() {
    _scrollDirection = 0;
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TrainingCalendarController>(
      builder: (context, vm, _) {
        final days = vm.days;
        if (days.isEmpty) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final rows = <RowData>[];
        int weekNumber = 1;
        int dayIndex = 0;

        while (dayIndex < days.length) {
          final startIndex = dayIndex;
          final startDate = days[startIndex].date;

          final endIndex = (startIndex + 6 < days.length)
              ? startIndex + 6
              : days.length - 1;
          final endDate = days[endIndex].date;

          rows.add(
            RowData.weekHeader(
              weekNumber: weekNumber,
              weekStart: startDate,
              weekEnd: endDate,
            ),
          );

          for (int i = 0; i < 7 && dayIndex < days.length; i++, dayIndex++) {
            rows.add(RowData.dayRow(dayIndex: dayIndex, plan: days[dayIndex]));
          }
          weekNumber++;
        }

        return Scaffold(
          backgroundColor: AppColors.bgColor,
          body: Column(
            children: [
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  children: [
                    TextWidget(
                      text: 'Training Calendar ',
                      fontSize: 20.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: vm.save,
                      child: TextWidget(
                        text: 'Save',
                        fontSize: 14.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: rows.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final row = rows[index];
                    if (row.isHeader) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        child: WeekBanner(
                          weekNumber: row.weekNumber!,
                          start: row.weekStart!,
                          end: row.weekEnd!,
                          monthNameGetter: _monthName,
                        ),
                      );
                    } else {
                      return Column(
                        children: [
                          DayRow(
                            dayIndex: row.dayIndex!,
                            plan: row.plan!,
                            weekdayLabel: _weekdayShort(row.plan!.date.weekday),
                            onDragUpdate: _handleDragUpdate,
                            onDragEnd: _stopAutoScroll,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            child: const Divider(color: Color(0xff282A39)),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class WeekBanner extends StatelessWidget {
  final int weekNumber;
  final DateTime start;
  final DateTime end;
  final String Function(int) monthNameGetter;

  const WeekBanner({
    Key? key,
    required this.weekNumber,
    required this.start,
    required this.end,
    required this.monthNameGetter,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final rangeText = '${monthNameGetter(start.month)} ${start.day}-${end.day}';

    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: const Color(0xFF111111),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                text: 'Week $weekNumber',
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: 5.h),
              TextWidget(
                text: rangeText,
                color: Colors.grey[400],
                fontSize: 10.sp,
              ),
            ],
          ),
          TextWidget(
            text: 'Total: 60min',
            color: Colors.grey[400],
            fontSize: 11.sp,
          ),
        ],
      ),
    );
  }
}

class DayRow extends StatelessWidget {
  final int dayIndex;
  final DayPlan plan;
  final String weekdayLabel;
  final void Function(DragUpdateDetails) onDragUpdate;
  final VoidCallback onDragEnd;

  const DayRow({
    Key? key,
    required this.dayIndex,
    required this.plan,
    required this.weekdayLabel,
    required this.onDragUpdate,
    required this.onDragEnd,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TrainingCalendarController>(context);
    final dayNumber = plan.date.day;
    final workouts = plan.workouts;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 15.w),
        SizedBox(
          width: 40,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 5.h),
              TextWidget(
                text: weekdayLabel,
                color: AppColors.whiteColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 5.h),
              TextWidget(
                text: '$dayNumber',
                color: AppColors.whiteColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
        Expanded(
          child: DragTarget<DragWorkoutData>(
            onWillAccept: (_) => true,
            onAccept: (data) {
              controller.moveWorkout(
                fromDayIndex: data.fromDayIndex,
                toDayIndex: dayIndex,
                workout: data.workout,
              );
            },
            builder: (context, candidateData, rejected) {
              final showHighlight = candidateData.isNotEmpty;

              return CustomContainer(
                margin: EdgeInsets.only(right: 5.w),
                borderRadius: 8.r,
                borderColor: showHighlight ? AppColors.tealColor : null,
                borderWidth: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (workouts.isEmpty)
                      Container(
                        height: 48,
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        decoration: BoxDecoration(
                          color: AppColors.bgColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          showHighlight ? 'Release to add here' : '',
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    SizedBox(),
                    for (final w in workouts)
                      Padding(
                        padding: EdgeInsets.only(bottom: 5.h),
                        child: LongPressDraggable<DragWorkoutData>(
                          data: DragWorkoutData(
                            fromDayIndex: dayIndex,
                            workout: w,
                          ),
                          feedback: Material(
                            color: Colors.transparent,
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width - 90,
                              child: WorkoutCard(w),
                            ),
                          ),
                          childWhenDragging: Opacity(
                            opacity: 0.25,
                            child: WorkoutCard(w),
                          ),
                          onDragUpdate: onDragUpdate,
                          onDragEnd: (details) => onDragEnd(),
                          onDraggableCanceled: (_, __) => onDragEnd(),
                          child: WorkoutCard(w),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class WorkoutCard extends StatelessWidget {
  final Workout w;

  const WorkoutCard(this.w, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final cardWidth = width - 90;

    return Container(
      width: cardWidth,
      height: 65.h,
      decoration: BoxDecoration(
        color: const Color(0xFF181818),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 5.w,
            height: 65.h,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8.r),
                bottomLeft: Radius.circular(8.r),
              ),
            ),
          ),
          SizedBox(width: 5.w),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: EdgeInsets.only(top: 8.h, right: 5.w),
              child: SvgPicture.asset(Appicons.dragIcon),
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: w.color.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(w.icon),
                      SizedBox(width: 5.w),
                      TextWidget(
                        text: w.label,
                        color: w.color,
                        fontSize: 8.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6.h),
                TextWidget(
                  text: w.title,
                  color: AppColors.whiteColor,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: TextWidget(
              text: w.duration,
              color: Colors.grey[400],
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
    );
  }
}
