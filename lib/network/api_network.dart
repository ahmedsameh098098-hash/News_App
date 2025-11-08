import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/core/constants/end_points.dart';
import '../core/constants/constants.dart';
import '../data/articles/ArticlesModel.dart';
import '../data/source/source_model.dart';

abstract class ApiNetwork {
  static Future<List<Source>> getAllSources(String categoryId) async {
    try {
      var queryParameters = {
        'apiKey': Constants.apiKey,
        'category': categoryId
      };

      var uri = Uri.https(
          Constants.baseUrl, EndPoints.getAllSources, queryParameters);

      var response = await http.get(uri);

      Map<String, dynamic> data = jsonDecode(response.body);

      var sourceModel = SourcesModel.fromJson(data);

      return sourceModel.sources;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  static Future<List<Article>> getAllArticles(
    String sourceId,
  ) async {
    try {
      var queryParameters = {"apiKey": Constants.apiKey, "sources": sourceId};
      var uri = Uri.https(
        Constants.baseUrl,
        EndPoints.getAllArticles,
        queryParameters,
      );

      var response = await http.get(uri);

      if (kDebugMode) {
        print(response.request);
        print(response.body);
      }

      Map<String, dynamic> data = jsonDecode(response.body);

      ArticleModel articleModel = ArticleModel.fromJson(data);
      return articleModel.articles;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  static Future<List<Article>> getSearchArticles({
    required String searchQuery,
    required int pageNumber,
  }) async {
    try {
      var queryParameters = {
        "apiKey": Constants.apiKey,
        "q": searchQuery,

      };
      var uri = Uri.https(
        Constants.baseUrl,
        EndPoints.getAllArticles,
        queryParameters,
      );

      var response = await http.get(uri);

      Map<String, dynamic> data = jsonDecode(response.body);

      ArticleModel articleModel = ArticleModel.fromJson(data);


      return articleModel.articles;
    } catch (e) {

      throw Exception(e.toString());
    }
  }
}
