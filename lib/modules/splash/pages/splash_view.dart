import 'package:flutter/material.dart';
import 'package:news_app/main.dart';

import '../../../core/routes/page_routes_name.dart';
import '../../../gen/assets.gen.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
     navigatorKey.currentState!.pushNamedAndRemoveUntil(
         PageRoutesName.home,
             (route) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Assets.images.appLogoImg.image(),
    );
  }
}
