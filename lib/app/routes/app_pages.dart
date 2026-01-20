import 'package:get/get.dart';

import '../modules/bantuan_menu/bindings/bantuan_menu_binding.dart';
import '../modules/bantuan_menu/views/bantuan_menu_view.dart';
import '../modules/category_detail/bindings/category_detail_binding.dart';
import '../modules/category_detail/views/category_detail_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/introduction/bindings/introduction_binding.dart';
import '../modules/introduction/views/introduction_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/materi_menu/bindings/materi_menu_binding.dart';
import '../modules/materi_menu/views/materi_menu_view.dart';
import '../modules/pengaturan_menu/bindings/pengaturan_menu_binding.dart';
import '../modules/pengaturan_menu/views/pengaturan_menu_view.dart';
import '../modules/peringkat/bindings/peringkat_binding.dart';
import '../modules/peringkat/views/peringkat_view.dart';
import '../modules/pretest_landing/bindings/pretest_landing_binding.dart';
import '../modules/pretest_landing/views/pretest_landing_view.dart';
import '../modules/pretest_question/bindings/pretest_question_binding.dart';
import '../modules/pretest_question/views/pretest_question_view.dart';
import '../modules/pretest_result/bindings/pretest_result_binding.dart';
import '../modules/pretest_result/views/pretest_result_view.dart';
import '../modules/profil/bindings/profil_binding.dart';
import '../modules/profil/views/profil_view.dart';
import '../modules/progres_menu/bindings/progres_menu_binding.dart';
import '../modules/progres_menu/views/progres_menu_view.dart';
import '../modules/register/bindings/register_binding.dart';
import '../modules/register/views/register_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: _Paths.HOME, page: () => HomeView(), binding: HomeBinding()),
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.INTRODUCTION,
      page: () => const IntroductionView(),
      binding: IntroductionBinding(),
    ),
    GetPage(
      name: _Paths.PRETEST_LANDING,
      page: () => PretestLandingView(),
      binding: PretestLandingBinding(),
    ),
    GetPage(
      name: _Paths.PRETEST_QUESTION,
      page: () => PretestQuestionView(),
      binding: PretestQuestionBinding(),
    ),
    GetPage(
      name: _Paths.PRETEST_RESULT,
      page: () => PretestResultView(),
      binding: PretestResultBinding(),
    ),
    GetPage(
      name: _Paths.CATEGORY_DETAIL,
      page: () => const CategoryDetailView(),
      binding: CategoryDetailBinding(),
    ),
    GetPage(
      name: _Paths.MATERI_MENU,
      page: () => MateriMenuView(),
      binding: MateriMenuBinding(),
    ),
    GetPage(
      name: _Paths.PROGRES_MENU,
      page: () => ProgresMenuView(),
      binding: ProgresMenuBinding(),
    ),
    GetPage(
      name: _Paths.PENGATURAN_MENU,
      page: () => PengaturanMenuView(),
      binding: PengaturanMenuBinding(),
    ),
    GetPage(
      name: _Paths.BANTUAN_MENU,
      page: () => BantuanMenuView(),
      binding: BantuanMenuBinding(),
    ),
    GetPage(
      name: _Paths.PERINGKAT,
      page: () => const PeringkatView(),
      binding: PeringkatBinding(),
    ),
    GetPage(
      name: _Paths.PROFIL,
      page: () => const ProfilView(),
      binding: ProfilBinding(),
    ),
  ];
}
