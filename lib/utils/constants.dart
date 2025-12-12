import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'InvestConnect';
  static const String tagline = 'Made With BrainBox';
  
  static const Color primaryColor = Color(0xFF5bbd00);
  static const Color secondaryColor = Color(0xFF4a9d00);
  static const Color backgroundColor = Color(0xFFF8F9FA);
  static const Color cardColor = Colors.white;
  static const Color textPrimary = Color(0xFF212529);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color dividerColor = Color(0xFFE9ECEF);
  
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;
  static const EdgeInsets screenPadding = EdgeInsets.all(16.0);
  static const EdgeInsets cardPadding = EdgeInsets.all(16.0);
  
  static const List<String> industries = [
    'Technology',
    'Healthcare',
    'Finance',
    'E-commerce',
    'Education',
    'Manufacturing',
    'Real Estate',
    'Energy',
  ];
  
  static const List<String> investmentRanges = [
    '\$10K - \$50K',
    '\$50K - \$100K',
    '\$100K - \$500K',
    '\$500K - \$1M',
    '\$1M+',
  ];
}