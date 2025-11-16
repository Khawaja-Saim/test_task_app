import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:test_task/controllers/home_controller.dart';
import 'package:test_task/controllers/mood_controller.dart';
import 'package:test_task/controllers/training_controller.dart';
import 'package:test_task/views/bottom_bar_screen.dart';
import 'package:test_task/views/mode_validation_screen.dart';
import 'package:test_task/views/training_calender_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => TrainingCalendarController()),
        ChangeNotifierProvider(create: (_) => MoodController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData.dark();
    return ScreenUtilInit(
      designSize: Size(375, 812),

      builder: (context, child) {
        return SafeArea(
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: baseTheme.copyWith(
              scaffoldBackgroundColor: const Color(0xFF02040A),
              textTheme: baseTheme.textTheme.apply(fontFamily: 'SFPro'),
            ),
            home: BottomBarScreen(),
          ),
        );
      },
    );
  }
}
