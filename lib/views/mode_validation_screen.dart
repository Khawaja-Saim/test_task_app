import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:test_task/controllers/mood_controller.dart';
import 'package:test_task/utils/constant/app_colors.dart';
import 'package:test_task/utils/constant/app_images.dart';
import 'package:test_task/utils/widget/custom_button.dart';
import 'package:test_task/utils/widget/text_widget.dart';

class MoodScreen extends StatelessWidget {
  // ignore: prefer_const_constructors_in_immutables
  MoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<MoodController>(context);

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16),

            TextWidget(
              text: 'Mood',
              color: Colors.white,
              fontSize: 22.sp,
              fontWeight: FontWeight.w600,
            ),

            SizedBox(height: 20.h),
            TextWidget(
              text: 'Start your day',
              color: Colors.grey[400],
              fontSize: 12.sp,
            ),

            SizedBox(height: 10.h),

            TextWidget(
              text: 'How are you feeling at the\nMoment?',
              color: Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
            Spacer(),

            Center(child: MoodRing()),

            SizedBox(height: 25.h),

            Center(
              child: TextWidget(
                text: vm.moodText,
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),

            Spacer(),

            CustomButton(
              text: 'Continue',
              ontap: () {},
              borderRadius: 12.r,
              buttonColor: AppColors.whiteColor,
              textColor: AppColors.bgColor,
            ),

            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}

class MoodRing extends StatelessWidget {
  const MoodRing({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, raints) {
        final size = math.min(raints.maxWidth, 260.0);

        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onPanStart: (details) =>
              _updateFromGesture(ctx, details.globalPosition),
          onPanUpdate: (details) =>
              _updateFromGesture(ctx, details.globalPosition),
          child: SizedBox(
            width: size,
            height: size,
            child: Consumer<MoodController>(
              builder: (_, vm, __) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size.square(size),
                      painter: _MoodRingPainter(vm.fraction),
                    ),

                    Image.asset(
                      vm.moodText.contains('Calm')
                          ? AppImages.calmImg
                          : vm.moodText.contains('Content')
                          ? AppImages.contentImg
                          : vm.moodText.contains('Peaceful')
                          ? AppImages.peacfulImg
                          : AppImages.happyImg,
                      height: 110.h,
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _updateFromGesture(BuildContext context, Offset globalPos) {
    final vm = Provider.of<MoodController>(context, listen: false);
    final box = context.findRenderObject() as RenderBox;
    final local = box.globalToLocal(globalPos);
    final size = box.size;
    final center = size.center(Offset.zero);

    final dx = local.dx - center.dx;
    final dy = local.dy - center.dy;

    final angle = math.atan2(dy, dx);
    // normalize 0..2pi
    final normalized = angle >= 0 ? angle : (2 * math.pi + angle);
    final fraction = normalized / (2 * math.pi);

    vm.updateFraction(fraction);
  }
}

/// -------------------- PAINTER --------------------

class _MoodRingPainter extends CustomPainter {
  final double fraction;

  _MoodRingPainter(this.fraction);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = math.min(size.width, size.height) / 2 - 20;

    final rect = Rect.fromCircle(center: center, radius: radius);

    final ringPaint = Paint()
      ..shader = SweepGradient(
        colors: [
          Colors.greenAccent,

          Colors.deepPurpleAccent.shade100,

          Colors.pink.shade400,
          Colors.orangeAccent,
          Colors.greenAccent,
        ],
        stops: [0.0, 0.13, 0.4, 0.7, 1],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, ringPaint);

    int segments = 12;
    final separatorPaint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    final innerR = radius - 10;

    final outerR = radius + 10;

    for (int i = 0; i < segments; i++) {
      final angle = (2 * math.pi / segments) * i;
      final p1 = Offset(
        center.dx + innerR * math.cos(angle),
        center.dy + innerR * math.sin(angle),
      );
      final p2 = Offset(
        center.dx + outerR * math.cos(angle),
        center.dy + outerR * math.sin(angle),
      );
      canvas.drawLine(p1, p2, separatorPaint);
    }

    // White thumb
    final angle = fraction * 2 * math.pi;
    final thumbX = center.dx + radius * math.cos(angle);
    final thumbY = center.dy + radius * math.sin(angle);
    final thumbCenter = Offset(thumbX, thumbY);

    final thumbShadow = Paint()
      ..color = Colors.black.withOpacity(0.25)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 6);

    canvas.drawCircle(thumbCenter, 18, thumbShadow);

    final thumbPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(thumbCenter, 18, thumbPaint);
  }

  @override
  bool shouldRepaint(covariant _MoodRingPainter oldDelegate) {
    return oldDelegate.fraction != fraction;
  }
}
