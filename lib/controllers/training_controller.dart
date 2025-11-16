// import 'package:flutter/material.dart';
// import 'package:test_task/models/training_calender_model.dart';
// import 'package:test_task/utils/constant/app_images.dart';

// class TrainingCalendarController extends ChangeNotifier {
//   final List<DayPlan> days = [];

//   TrainingCalendarController() {
//     _initMonthDays();
//     _seedSampleData();
//   }

//   void _initMonthDays() {
//     final now = DateTime.now();
//     final first = DateTime(now.year, now.month, 1);
//     final totalDays = DateUtils.getDaysInMonth(now.year, now.month);

//     for (int i = 0; i < totalDays; i++) {
//       days.add(DayPlan(date: first.add(Duration(days: i))));
//     }
//   }

//   void _seedSampleData() {
//     final arm = Workout(
//       label: 'Arms Workout',
//       icon: Appicons.armIcon,
//       title: 'Arm Blaster',
//       duration: '25m - 30m',
//       color: const Color(0xFF0BA879),
//     );
//     final leg = Workout(
//       icon: Appicons.legIcon,
//       label: 'Leg Workout',
//       title: 'Leg Day Blitz',
//       duration: '25m - 30m',
//       color: const Color(0xFF4460FF),
//     );

//     if (days.length >= 4) {
//       days[0].workouts.add(arm);
//       days[3].workouts.add(leg);
//     }
//   }

//   void moveWorkout({
//     required int fromDayIndex,
//     required int toDayIndex,
//     required Workout workout,
//   }) {
//     if (fromDayIndex == toDayIndex) return;
//     days[fromDayIndex].workouts.remove(workout);
//     days[toDayIndex].workouts.add(workout);
//     notifyListeners();
//   }

//   void save() {
//     // Only in-memory; extend later if needed
//     notifyListeners();
//   }
// }

import 'package:flutter/material.dart';
import 'package:test_task/models/training_calender_model.dart';
import 'package:test_task/utils/constant/app_images.dart';

class TrainingCalendarController extends ChangeNotifier {
  final List<DayPlan> days = [];

  TrainingCalendarController() {
    _initMonthDays();
    _seedSampleData();
  }

  void _initMonthDays() {
    final now = DateTime.now();
    final first = DateTime(now.year, now.month, 1);
    final totalDays = DateUtils.getDaysInMonth(now.year, now.month);

    for (int i = 0; i < totalDays; i++) {
      days.add(DayPlan(date: first.add(Duration(days: i))));
    }
  }

  void _seedSampleData() {
    final arm = Workout(
      label: 'Arms Workout',
      icon: Appicons.armIcon,
      title: 'Arm Blaster',
      duration: '25m - 30m',
      color: const Color(0xFF0BA879),
    );
    final leg = Workout(
      icon: Appicons.legIcon,
      label: 'Leg Workout',
      title: 'Leg Day Blitz',
      duration: '25m - 30m',
      color: const Color(0xFF4460FF),
    );

    if (days.length >= 4) {
      days[0].workouts.add(arm);
      days[3].workouts.add(leg);
    }
  }

  void moveWorkout({
    required int fromDayIndex,
    required int toDayIndex,
    required Workout workout,
  }) {
    if (fromDayIndex == toDayIndex) return;
    days[fromDayIndex].workouts.remove(workout);
    days[toDayIndex].workouts.add(workout);
    notifyListeners();
  }

  void save() {
    // Only in-memory; extend later if needed
    notifyListeners();
  }
}
