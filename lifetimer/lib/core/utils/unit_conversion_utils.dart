import 'package:flutter/material.dart';

enum Gender {
  male,
  female,
  nonBinary,
  preferNotToSay;

  static Gender fromString(String? value) {
    switch (value) {
      case 'male':
        return Gender.male;
      case 'female':
        return Gender.female;
      case 'non_binary':
        return Gender.nonBinary;
      case 'prefer_not_to_say':
        return Gender.preferNotToSay;
      default:
        return Gender.preferNotToSay;
    }
  }

  String toDatabaseString() {
    switch (this) {
      case Gender.male:
        return 'male';
      case Gender.female:
        return 'female';
      case Gender.nonBinary:
        return 'non_binary';
      case Gender.preferNotToSay:
        return 'prefer_not_to_say';
    }
  }

  String get displayName {
    switch (this) {
      case Gender.male:
        return 'Male';
      case Gender.female:
        return 'Female';
      case Gender.nonBinary:
        return 'Non-binary';
      case Gender.preferNotToSay:
        return 'Prefer not to say';
    }
  }

  String get emoji {
    switch (this) {
      case Gender.male:
        return '👨';
      case Gender.female:
        return '👩';
      case Gender.nonBinary:
        return '🧑';
      case Gender.preferNotToSay:
        return '👤';
    }
  }
}

enum HeightUnit {
  metric('cm', 'cm'),
  imperial('ft/in', 'ft/in');

  const HeightUnit(this.code, this.displayName);
  final String code;
  final String displayName;
}

enum WeightUnit {
  metric('kg', 'kg'),
  imperial('lbs', 'lbs');

  const WeightUnit(this.code, this.displayName);
  final String code;
  final String displayName;
}

class UnitConversionUtils {
  // Height conversions
  static double cmToInches(double cm) => cm / 2.54;
  static double inchesToCm(double inches) => inches * 2.54;
  
  static String cmToFeetInches(double cm) {
    final totalInches = cmToInches(cm);
    final feet = (totalInches / 12).floor();
    final inches = (totalInches % 12).round();
    return "${feet}'${inches}\"";
  }
  
  static double feetInchesToCm(String feetInches) {
    final parts = feetInches.replaceAll('"', '').replaceAll("'", ' ').split(' ');
    final feet = double.tryParse(parts[0]) ?? 0;
    final inches = double.tryParse(parts.length > 1 ? parts[1] : '0') ?? 0;
    return inchesToCm(feet * 12 + inches);
  }

  // Weight conversions
  static double kgToLbs(double kg) => kg * 2.20462;
  static double lbsToKg(double lbs) => lbs / 2.20462;

  // BMI calculation
  static double calculateBmi(double weightKg, double heightCm) {
    if (weightKg <= 0 || heightCm <= 0) return 0;
    final heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }

  static String getBmiCategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal weight';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  static Color getBmiColor(double bmi) {
    if (bmi < 18.5) return Colors.blue;
    if (bmi < 25) return Colors.green;
    if (bmi < 30) return Colors.orange;
    return Colors.red;
  }

  // Age calculation
  static int calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month || 
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  // Format height for display
  static String formatHeight(double cm, HeightUnit unit) {
    switch (unit) {
      case HeightUnit.metric:
        return '${cm.toStringAsFixed(1)} cm';
      case HeightUnit.imperial:
        return cmToFeetInches(cm);
    }
  }

  // Format weight for display
  static String formatWeight(double kg, WeightUnit unit) {
    switch (unit) {
      case WeightUnit.metric:
        return '${kg.toStringAsFixed(1)} kg';
      case WeightUnit.imperial:
        final lbs = kgToLbs(kg);
        return '${lbs.toStringAsFixed(1)} lbs';
    }
  }

  // Parse height from input
  static double? parseHeight(String input, HeightUnit unit) {
    try {
      switch (unit) {
        case HeightUnit.metric:
          final value = double.tryParse(input.replaceAll(RegExp(r'[^0-9.]'), ''));
          return value;
        case HeightUnit.imperial:
          return feetInchesToCm(input);
      }
    } catch (e) {
      return null;
    }
  }

  // Parse weight from input
  static double? parseWeight(String input, WeightUnit unit) {
    try {
      final value = double.tryParse(input.replaceAll(RegExp(r'[^0-9.]'), ''));
      if (value == null) return null;
      
      switch (unit) {
        case WeightUnit.metric:
          return value;
        case WeightUnit.imperial:
          return lbsToKg(value);
      }
    } catch (e) {
      return null;
    }
  }
}

class BiometricData {
  final int? age;
  final Gender? gender;
  final double? heightCm;
  final double? weightKg;
  final HeightUnit heightUnit;
  final WeightUnit weightUnit;

  const BiometricData({
    this.age,
    this.gender,
    this.heightCm,
    this.weightKg,
    this.heightUnit = HeightUnit.metric,
    this.weightUnit = WeightUnit.metric,
  });

  double? get bmi {
    if (heightCm == null || weightKg == null) return null;
    return UnitConversionUtils.calculateBmi(weightKg!, heightCm!);
  }

  String get bmiCategory {
    final bmiValue = bmi;
    if (bmiValue == null) return '';
    return UnitConversionUtils.getBmiCategory(bmiValue);
  }

  String get formattedHeight {
    if (heightCm == null) return '';
    return UnitConversionUtils.formatHeight(heightCm!, heightUnit);
  }

  String get formattedWeight {
    if (weightKg == null) return '';
    return UnitConversionUtils.formatWeight(weightKg!, weightUnit);
  }

  BiometricData copyWith({
    int? age,
    Gender? gender,
    double? heightCm,
    double? weightKg,
    HeightUnit? heightUnit,
    WeightUnit? weightUnit,
  }) {
    return BiometricData(
      age: age ?? this.age,
      gender: gender ?? this.gender,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      heightUnit: heightUnit ?? this.heightUnit,
      weightUnit: weightUnit ?? this.weightUnit,
    );
  }
}
