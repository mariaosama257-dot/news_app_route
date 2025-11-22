import 'package:flutter/material.dart';
import 'package:news_app/core/routes/page_routes_name.dart';
import 'package:news_app/modules/splash/pages/splash_view.dart';

import '../../models/article_data.dart';
import '../../modules/home/views/home_view.dart';
import '../../modules/home/views/news_details_view.dart';
import '../../modules/home/views/search_view.dart';

abstract class AppRouter{
 static Route<dynamic> onGenerateRoute(RouteSettings settings){
    switch(settings.name){
      case PageRoutesName.initial:
        return MaterialPageRoute(builder: (context) => const SplashView());

        case PageRoutesName.home:
        return MaterialPageRoute(builder: (context) => const HomeView());

      case PageRoutesName.news_details:
        final article = settings.arguments as ArticleData;
        return MaterialPageRoute(builder: (context) => NewsDetailsView(articleData: article));

      case PageRoutesName.search:
        return MaterialPageRoute(builder: (context) => const SearchView());

        default:
        return MaterialPageRoute(builder: (context) => const SplashView());


    }
  }
  }
