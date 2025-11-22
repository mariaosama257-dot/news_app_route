import 'package:flutter/material.dart';
import '../../../Models/category_data.dart';
import '../../../gen/assets.gen.dart';


class HomeViewModel extends ChangeNotifier {
  CategoryData? _selectedCategory;


  List<CategoryData> categoryList = [
    CategoryData(
        CategoryID: 'general',
        CategoryName: 'General',
        lightImage: Assets.images.generalImg.path,
        darkImage: Assets.images.generalLight.path
    ),
    CategoryData(
        CategoryID: 'business',
        CategoryName: 'Business',
        lightImage: Assets.images.businessImg.path,
        darkImage: Assets.images.busniessLight.path
    ),
    CategoryData(
        CategoryID: 'sports',
        CategoryName: 'Sports',
        lightImage: Assets.images.sportsImg.path,
        darkImage: Assets.images.sportLight.path
    ),
    CategoryData(
        CategoryID: 'technology',
        CategoryName: 'Technology',
        lightImage: Assets.images.technologyImg.path,
        darkImage: Assets.images.technologyLight.path
    ),
    CategoryData(
        CategoryID: 'science',
        CategoryName: 'Science',
        lightImage: Assets.images.scienceImg.path,
        darkImage: Assets.images.scienceLight.path
    ),
    CategoryData(
        CategoryID: 'health',
        CategoryName: 'Health',
        lightImage: Assets.images.healthImg.path,
        darkImage: Assets.images.healthLight.path
    ),
    CategoryData(
        CategoryID: 'entertainment',
        CategoryName: 'Entertainment',
        lightImage: Assets.images.entertainmentImg.path,
        darkImage: Assets.images.entertainmentLight.path
    ),
  ];

  CategoryData? get selectedCategory => _selectedCategory;

  void onSelectCategory(CategoryData categoryData) {
    _selectedCategory = categoryData;
    notifyListeners();
  }

  void backToHome() {
    _selectedCategory = null;
    notifyListeners();
  }
}