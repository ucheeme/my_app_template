import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:my_template/src/router/app_router.dart';

@RoutePage()
class SplashScreenPage extends HookWidget {
  const SplashScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      // Simulate a network request or some initialization logic
      Future.delayed(const Duration(seconds: 3), () {
          context.router.replace(SignInRoute());
          return;
      });
      return;
    }, []);
    return Scaffold(
      body: Icon(
        Icons.icecream_outlined,
        size: 70,
      ),
    );
  }
}
