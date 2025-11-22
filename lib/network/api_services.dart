import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:news_app/models/article_data.dart';
import 'package:news_app/network/api_constants.dart';

import '../models/source_data.dart';
import 'end_points.dart';

abstract class ApiServices {
  static Future<List<SourceData>> getAllSources(String categoryID) async {
    try {
      Map<String, dynamic>? queryParameters = {
        'apiKey': ApiConstants.apiKey,
        'category': categoryID,
      };
      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.sources, queryParameters),
      );

      List<SourceData> sourceList = [];

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        for (var element in data['sources']) {
          var dataObject = SourceData.fromJson(element);
          sourceList.add(dataObject);
        }
      }
      return sourceList;
    } catch (error) {
      log('Error in getAllSources: $error');
      throw Exception('Failed to load sources.');
    }
  }

  static Future<List<ArticleData>> getAllArticles(String sourceID) async {
    try {
      Map<String, dynamic>? queryParameters = {
        'apiKey': ApiConstants.apiKey,
        'sources': sourceID,
      };
      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.topHeadlines, queryParameters),
      );

      List<ArticleData> articleList = [];

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        for (var element in data['articles']) {
          var dataObject = ArticleData.fromJson(element);
          articleList.add(dataObject);
        }
      }
      return articleList;

    } catch (error) {
      log('Error in getAllArticles: $error');
      throw Exception('Failed to load articles.');
    }
  }

  static Future<List<ArticleData>> searchArticles(String keyword) async {
    try {
      Map<String, dynamic>? queryParameters = {
        'apiKey': ApiConstants.apiKey,
        'q': keyword,
        'language': 'en',
      };
      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.everything, queryParameters),
      );

      List<ArticleData> articleList = [];

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        for (var element in data['articles']) {
          var dataObject = ArticleData.fromJson(element);
          articleList.add(dataObject);
        }
      }
      return articleList;

    } catch (error) {
      log('Error in searchArticles: $error');
      throw Exception('Failed to search articles.');
    }
  }

}
