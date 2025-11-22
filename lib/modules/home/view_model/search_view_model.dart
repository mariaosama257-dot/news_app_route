import 'package:flutter/material.dart';
import 'dart:async';
import '../../../models/article_data.dart';
import '../../../network/api_services.dart';


class SearchViewModel extends ChangeNotifier {
  List<ArticleData> _searchResult = [];
  bool _isLoading = false;
  Timer? _debounce;

  List<ArticleData> get searchResult => _searchResult;
  bool get isLoading => _isLoading;

  Future<void> searchForArticles(String keyword) async {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () async {
      final trimmedKeyword = keyword.trim();

      if (trimmedKeyword.isEmpty) {
        _searchResult = [];
        _isLoading = false;
        notifyListeners();
        return;
      }

      _isLoading = true;
      notifyListeners();

      try {
        _searchResult = await ApiServices.searchArticles(trimmedKeyword);
      } catch (error) {
        debugPrint('Search Error: $error');
        _searchResult = [];
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}