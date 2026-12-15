import 'package:get/get.dart';

import '../modules/add-anc/bindings/add_anc_binding.dart';
import '../modules/add-anc/views/add_anc_view.dart';
import '../modules/bumil-list-bidan/bindings/bumil_list_bidan_binding.dart';
import '../modules/bumil-list-bidan/views/bumil_list_bidan_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home_bidan/bindings/home_bidan_binding.dart';
import '../modules/home_bidan/views/home_bidan_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.HOME_BIDAN,
      page: () => const HomeBidanViews(),
      binding: HomeBidanBinding(),
    ),
    GetPage(
      name: _Paths.BUMIL_LIST_BIDAN,
      page: () => const BumilListBidanView(),
      binding: BumilListBidanBinding(),
    ),
    GetPage(
      name: _Paths.ADD_ANC,
      page: () => const AddAncView(),
      binding: AddAncBinding(),
    ),
  ];
}
