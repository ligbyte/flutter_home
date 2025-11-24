import 'package:get/get.dart';

import 'package:cow/pages/home/home.dart';

class AppRouter {
  static const home = '/';
  static final error = routes.first;

  static final routes = [
    GetPage(
      name: home,
      page: () => GetPlatform.isDesktop ? HomeDesktopPage() : HomeMobilePage(),
    ),
  ];
}
