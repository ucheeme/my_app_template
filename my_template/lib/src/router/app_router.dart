import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_template/src/features/auth/presentation/page/sign_in_page.dart';
import 'package:my_template/src/features/auth/presentation/page/splash_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page|Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRouteRoute.page, path: '/', initial: true),
     AutoRoute(page: SignInRoute.page, path: '/sign-in'),
   ];
}
