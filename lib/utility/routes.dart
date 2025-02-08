import 'package:egrampanchayat/App/home/home_screen.dart';
import 'package:egrampanchayat/app/history/history_screen.dart';
import 'package:egrampanchayat/app/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppRouter {
  static const String splash = '/splash';
  static const String home = '/home';
  static const String history = '/history';

  static List<GetPage> routes = [
    GetPage(
      name: splash,
      page: () => SplashScreen(),
    ),
    GetPage(
      name: home,
      page: () => HomeScreen(),
      transition: Transition.size,
      transitionDuration: Durations.medium3,
    ),
    GetPage(
      name: history,
      page: () => HistoryScreen(),
      transition: Transition.size,
      transitionDuration: Durations.medium3,
    ),
  ];
}
