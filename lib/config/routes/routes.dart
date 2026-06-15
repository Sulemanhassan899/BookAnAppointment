import 'package:appointment_booking/views/screen/launch/splash.dart';
import 'package:get/get.dart';

class AppRoutes {
  static final List<GetPage> pages = [
    GetPage(name: AppLinks.SplashScreen, page: () => const SplashScreen()),
  ];
}

class AppLinks {
  static const SplashScreen = '/SplashScreen';
}
