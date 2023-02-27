import 'package:get/get.dart';

import 'package:elize_app/app/modules/acces-tipes/bindings/acces_tipes_binding.dart';
import 'package:elize_app/app/modules/acces-tipes/views/acces_tipes_view.dart';
import 'package:elize_app/app/modules/home/bindings/home_binding.dart';
import 'package:elize_app/app/modules/home/views/home_view.dart';
import 'package:elize_app/app/modules/institutions/bindings/institutions_binding.dart';
import 'package:elize_app/app/modules/institutions/views/institutions_view.dart';
import 'package:elize_app/app/modules/login/bindings/login_binding.dart';
import 'package:elize_app/app/modules/login/views/login_view.dart';
import 'package:elize_app/app/modules/representatives/bindings/representatives_binding.dart';
import 'package:elize_app/app/modules/representatives/views/representatives_view.dart';
import 'package:elize_app/app/modules/reset_password/bindings/reset_password_binding.dart';
import 'package:elize_app/app/modules/reset_password/views/reset_password_view.dart';
import 'package:elize_app/app/modules/splash/bindings/splash_binding.dart';
import 'package:elize_app/app/modules/splash/views/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD,
      page: () => ResetPasswordView(),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.INSTITUTIONS,
      page: () => InstitutionsView(),
      binding: InstitutionsBinding(),
    ),
    GetPage(
      name: _Paths.REPRESENTATIVES,
      page: () => RepresentativesView(),
      binding: RepresentativesBinding(),
    ),
    GetPage(
      name: _Paths.ACCES_TIPES,
      page: () => AccesTipesView(),
      binding: AccesTipesBinding(),
    ),
  ];
}
