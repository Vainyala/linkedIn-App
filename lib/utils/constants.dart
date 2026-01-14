
// utils/constants.dart
import 'package:flutter/material.dart';

class AppConstants {

  // Domain Colors
  static const Color domain1Color = Color(0xFF2196F3); // 'App Development'
  static const Color domain2Color = Color(0xFF4CAF50); // 'Accountant'
  static const Color domain3Color = Color(0xFFFF9800); // UI/UX Design

  // Section Colors
  static const Color educationColor = Colors.teal;
  static const Color experienceColor = Colors.blue;
  static const Color projectColor = Colors.orange;
  static const Color certificationColor = Colors.purple;
  static const Color skillColor = Colors.green;

  // Dimension Constants
  static const double defaultPadding = 16.0;
  static const double cardElevation = 2.0;
  static const double borderRadius = 12.0;
  static const double iconSize = 24.0;

  // Domain Names
  static const String domain1Name = 'App Development';
  static const String domain2Name = 'Accountant';
  static const String domain3Name = 'UI/UX Design';

  // Text Styles
  static const TextStyle headerStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle subheaderStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static TextStyle bodyTextStyle = TextStyle(
    fontSize: 14,
    color: Colors.grey.shade700,
  );
}