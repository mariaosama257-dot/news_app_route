import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'App_Manager/app_provider.dart';
import 'Core/Theme/app_theme_manager.dart';
import 'core/routes/app_router.dart';
import 'core/routes/page_routes_name.dart';
import 'l10n/app_localizations.dart';
import 'modules/home/view_model/home_view_model.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configLoading();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),

        ChangeNotifierProvider(create: (_) => HomeViewModel()),
      ],
      child: const NewsApp(),
    ),
  );
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      themeMode: provider.currentTheme,
      theme: AppThemeManager.lightTheme,
      darkTheme: AppThemeManager.darkTheme,

      initialRoute: PageRoutesName.home,
      onGenerateRoute: AppRouter.onGenerateRoute,
      navigatorKey: navigatorKey,

      locale: Locale(provider.currentLanguage),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],

      builder: EasyLoading.init(
        builder: BotToastInit(),
      ),
      navigatorObservers: [BotToastNavigatorObserver()],
    );
  }
}

void configLoading() {
  EasyLoading.instance
    ..indicatorType = EasyLoadingIndicatorType.ring
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.white
    ..backgroundColor = const Color(0xFF39A552)
    ..indicatorColor = Colors.white
    ..textColor = Colors.white
    ..maskColor = Colors.blue.withOpacity(0.5)
    ..userInteractions = false
    ..dismissOnTap = false;
}
// import 'package:flutter/material.dart';
// import 'package:news_app/core/routes/app_router.dart';
// import 'package:news_app/core/routes/page_routes_name.dart';
//
// GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: ThemeData(
//         scaffoldBackgroundColor: Colors.white,
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Colors.transparent,
//           titleTextStyle: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.w500,
//             color: Color(0xff171717),
//           )
//         ),
//       ),
//       initialRoute: PageRoutesName.initial,
//       onGenerateRoute: AppRouter.onGenerateRoute,
//       debugShowCheckedModeBanner: false,
//       navigatorKey: navigatorKey,
//     );
//   }
// }
//
