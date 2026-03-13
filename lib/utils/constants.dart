import 'package:flutter/material.dart';

import 'colors.dart';

class AppConstant {
  static const String baseAdminUrl = 'http://72.61.172.11:8081';
  static const String baseUserUrl = 'http://72.61.172.11:8083';
  static ThemeData themeData = ThemeData.light().copyWith(
    tabBarTheme: TabBarThemeData(
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      indicatorColor: const Color(activeColor),
      indicatorSize: TabBarIndicatorSize.tab,
      labelColor: const Color(primaryColor),
      unselectedLabelColor: const Color(0xFF475569),
      labelStyle: const TextStyle(
        fontFamily: 'PoppinsRegular',
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.06,
      ),
      unselectedLabelStyle: const TextStyle(
        fontFamily: 'PoppinsRegular',
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.06,
      ),
      labelPadding: EdgeInsetsGeometry.zero,
    ),
    appBarTheme: AppBarTheme(
      scrolledUnderElevation: 0,
      backgroundColor: const Color(0xFFFFFFFF),
      iconTheme: const IconThemeData(color: Color(primaryColor)),
    ),
    scaffoldBackgroundColor: const Color(0xFFFFFFFF),
  );
}
