import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:my_template/src/core/theme/app_theme.dart';
import 'package:my_template/src/core/theme/light_theme.dart';
import 'package:my_template/src/core/util/environment.dart';
import 'package:my_template/src/di/locator.dart';
import 'package:my_template/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:my_template/src/l10n/app_localizations.dart';
import 'package:my_template/src/router/app_router.dart';
import 'package:my_template/src/services/local_storage_service.dart';
import 'package:my_template/src/shared/wrapper/dismiss_keyboard.dart';

void main() {

  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await initLocator();
    await dotenv.load(fileName: Environment.development.envFileName);
    await Hive.initFlutter();
    await locator<LocalStorageService>().initDB();
    // await Firebase.initializeApp(
    //   options: DefaultFirebaseOptions.currentPlatform,
    // );
    // FlutterError.onError = (error) {
    //   FirebaseCrashlytics.instance.recordFlutterFatalError(error);
    // };
    // PlatformDispatcher.instance.onError = (error,stack){
    //         FirebaseCrashlytics.instance.recordError(error,stack);
    //         return true;
    // };
    runApp(MyApp());
  }, (error, stackTrace) {
    // log(error.toString(), stackTrace: stackTrace);
    // FlutterError.onError = (error) {
    //         FirebaseCrashlytics.instance.recordFlutterFatalError(error);
    // };
    // PlatformDispatcher.instance.onError = (error,stack){
    //         FirebaseCrashlytics.instance.recordError(error,stack);
    //         return true;
    // };
  });
  // runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  final appRouter = AppRouter();
  @override
  Widget build(BuildContext context) => DismissKeyboard(
    child: MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (context, _) => MaterialApp.router(
          theme: AppTheme().defaultAppTheme,
          darkTheme: lightTheme,
          debugShowCheckedModeBanner: false,
          title: 'Template App',
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          // locale: context.watch<LocaleBloc>().state.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: appRouter.config(
            navigatorObservers: () => [AutoRouteObserver()],
          ),
        ),
      ),
    ),
  );
}
