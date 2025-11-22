import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../models/article_data.dart';
import '../../../models/source_data.dart';
import '../../../network/api_services.dart';

class ArticleViewModel extends ChangeNotifier {
  int _selectedIndex = 0;
  List<SourceData> _sourceList = [];
  List<ArticleData> _articleList = [];

  bool _isLoadingSources = true;
  bool bool_isLoadingArticles = false;

  int get selectedIndex => _selectedIndex;
  List<SourceData> get sourceList => _sourceList;
  List<ArticleData> get articleList => _articleList;

  bool get isLoadingSources => _isLoadingSources;
  bool get isLoadingArticles => bool_isLoadingArticles;


  Future<void> getAllSources(String categoryID) async {
    _isLoadingSources = true;
    notifyListeners();

    try {
      _sourceList = await ApiServices.getAllSources(categoryID);

      if (_sourceList.isNotEmpty) {
        getAllArticles(_sourceList[0].SourceId);
      }
    } catch (error) {
      debugPrint('Error loading sources: $error');
    } finally {
      _isLoadingSources = false;
      notifyListeners();
    }
  }

  Future<void> getAllArticles(String sourceID) async {
    bool_isLoadingArticles = true;
    notifyListeners();

    try {
      _articleList = await ApiServices.getAllArticles(sourceID);
    } catch (error) {
      debugPrint('Error loading articles for source $sourceID: $error');
      _articleList = [];
    } finally {
      bool_isLoadingArticles = false;
      notifyListeners();
    }
  }

  void changeTabIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}