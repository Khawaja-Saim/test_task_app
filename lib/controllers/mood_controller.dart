import 'package:flutter/material.dart';

class MoodController extends ChangeNotifier {
  double _fraction = 0.0;

  double get fraction => _fraction;

  void updateFraction(double fraction) {
    _fraction = fraction.clamp(0.0, 1.0);
    notifyListeners();
  }

  MoodType get mood {
    final v = _fraction;

    if (v > 0.1 && v <= 0.3) {
      return MoodType.content;
    }

    if (v > 0.2 && v <= 0.55) {
      return MoodType.peaceful;
    }

    if (v > 0.4 && v <= 0.8) {
      return MoodType.happy;
    }

    return MoodType.calm;
  }

  String get moodText {
    switch (mood) {
      case MoodType.calm:
        return 'Calm';
      case MoodType.content:
        return 'Content';
      case MoodType.peaceful:
        return 'Peaceful';
      case MoodType.happy:
        return 'Happy';
    }
  }
}

enum MoodType { calm, content, peaceful, happy }
