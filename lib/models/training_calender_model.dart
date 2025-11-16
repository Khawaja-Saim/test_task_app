import 'package:flutter/animation.dart';

class Workout {
  final String label;

  final String title;
  final String icon;

  final String duration;
  final Color color;

  Workout({
    required this.icon,
    required this.label,
    required this.title,
    required this.duration,
    required this.color,
  });
}

class DayPlan {
  final DateTime date;
  final List<Workout> workouts;

  DayPlan({required this.date, List<Workout>? workouts})
    : workouts = workouts ?? [];
}

class DragWorkoutData {
  final int fromDayIndex;
  final Workout workout;

  DragWorkoutData({required this.fromDayIndex, required this.workout});
}

class RowData {
  final bool isHeader;
  final int? weekNumber;
  final DateTime? weekStart;
  final DateTime? weekEnd;
  final int? dayIndex;
  final DayPlan? plan;

  RowData.weekHeader({
    required this.weekNumber,
    required this.weekStart,
    required this.weekEnd,
  }) : isHeader = true,
       dayIndex = null,
       plan = null;

  RowData.dayRow({required this.dayIndex, required this.plan})
    : isHeader = false,
      weekNumber = null,
      weekStart = null,
      weekEnd = null;
}
