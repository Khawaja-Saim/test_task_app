// import 'package:flutter/widgets.dart';

// class HomeController extends ChangeNotifier {}

import 'dart:async';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel() {
    _now = DateTime.now();
    _selectedDate = DateTime.now();
    _generateCurrentWeekDays();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      _now = DateTime.now();
      notifyListeners();
    });
  }

  late DateTime _now;
  late DateTime _selectedDate;
  late List<DateTime> _currentWeekDays;
  double _hydrationMl = 0;

  final double _hydrationGoalMl = 2000; // 2L
  Timer? _timer;

  DateTime get now => _now;
  DateTime get selectedDate => _selectedDate;
  List<DateTime> get currentWeekDays => _currentWeekDays;
  void goToPreviousMonth() {
    final prevMonth = DateTime(
      _selectedDate.year,
      _selectedDate.month - 1,
      _selectedDate.day,
    );

    _selectedDate = prevMonth;
    _generateCurrentWeekDays();
    notifyListeners();
  }

  void goToNextMonth() {
    final nextMonth = DateTime(
      _selectedDate.year,
      _selectedDate.month + 1,
      _selectedDate.day,
    );

    _selectedDate = nextMonth;
    _generateCurrentWeekDays();
    notifyListeners();
  }

  double get hydrationMl => _hydrationMl;
  double get hydrationPercent =>
      _hydrationGoalMl == 0 ? 0 : (_hydrationMl / _hydrationGoalMl).clamp(0, 1);

  bool get isDayTime => _now.hour >= 6 && _now.hour < 18;

  int get weekOfMonth {
    final day = _selectedDate.day;
    return ((day - 1) ~/ 7) + 1;
  }

  int get totalWeeksInMonth {
    final daysInMonth = DateUtils.getDaysInMonth(
      _selectedDate.year,
      _selectedDate.month,
    );
    return ((daysInMonth + 6) ~/ 7);
  }

  void onDateSelected(DateTime date) {
    _selectedDate = date;
    _generateCurrentWeekDays();
    notifyListeners();
  }

  void _generateCurrentWeekDays() {
    // Monday-based week
    final int weekday = _selectedDate.weekday; // Mon=1..Sun=7
    final DateTime weekStart = _selectedDate.subtract(
      Duration(days: weekday - 1),
    );
    _currentWeekDays = List.generate(
      7,
      (index) => weekStart.add(Duration(days: index)),
    );
  }

  int btmIndex = 0;
  void updateBottomBarIndex(index) {
    btmIndex = index;
    notifyListeners();
  }

  void addHydration(int ml) {
    _hydrationMl += ml;
    if (_hydrationMl > _hydrationGoalMl) {
      _hydrationMl = _hydrationGoalMl;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
