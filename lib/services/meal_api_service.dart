
import 'dart:convert';
import 'dart:io' show SocketException;
import 'dart:async' show TimeoutException;

import 'package:http/http.dart' as http;

import '../models/meal_category.dart';
import '../models/meal.dart';
import 'api_exception.dart';

class MealApiService {
  
  static const String _host     = 'www.themealdb.com';
  static const String _basePath = '/api/json/v1/1';
  static const Duration _timeout = Duration(seconds: 10);
  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept':       'application/json',
  };

  MealApiService._internal();
  static final MealApiService _instance = MealApiService._internal();
  factory MealApiService() => _instance;



  Future<List<MealCategory>> fetchAllCategories() async {
    final uri = Uri.https(_host, '$_basePath/categories.php');
    final response = await _get(uri);
    return _parseCategoryList(response.body);
  }


  Future<List<Meal>> fetchMealsByCategory(String category) async {
    assert(category.isNotEmpty, 'fetchMealsByCategory: category must not be empty');
    final uri = Uri.https(
      _host,
      '$_basePath/filter.php',
      {'c': category},
    );
    final response = await _get(uri);
    return _parseMealList(response.body);
  }


  Future<Meal> fetchMealById(String mealId) async {
    assert(mealId.isNotEmpty, 'fetchMealById: mealId must not be empty');
    final uri = Uri.https(_host, '$_basePath/lookup.php', {'i': mealId});
    final response = await _get(uri);
    return _parseSingleMeal(response.body);
  }

  
  Future<List<Meal>> searchMeals(String query) async {
    if (query.trim().isEmpty) return const [];
    final uri = Uri.https(_host, '$_basePath/search.php', {'s': query});
    final response = await _get(uri);
    return _parseMealList(response.body);
  }


  
  Future<http.Response> _get(Uri uri) async {
    try {
      final response = await http
          .get(uri, headers: _headers)
          .timeout(_timeout);
      _checkResponse(response);
      return response;
    } on SocketException catch (e) {
      throw ApiException.noInternet(originalError: e);
    } on TimeoutException catch (e) {
      throw ApiException.timeout(originalError: e);
    } on ApiException {
      rethrow;
    } on FormatException catch (e) {
      throw ApiException.badFormat(originalError: e);
    } catch (e) {
      throw ApiException.unknown(e);
    }
  }

  
  void _checkResponse(http.Response response) {
    if (response.statusCode != 200) {
      throw ApiException.serverError(
        response.statusCode,
        originalError: response.body,
      );
    }
  }


  List<MealCategory> _parseCategoryList(String body) {
    try {
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final list    = decoded['categories'] as List<dynamic>?;
      if (list == null) {
        throw ApiException.badFormat(
            originalError: 'categories.php: missing "categories" key');
      }
      return list
          .map((e) => MealCategory.fromJson(e as Map<String, dynamic>))
          .toList(growable: false);
    } on ApiException {
      rethrow;
    } on FormatException catch (e) {
      throw ApiException.badFormat(originalError: e);
    } on TypeError catch (e) {
      throw ApiException.badFormat(originalError: e);
    } catch (e) {
      throw ApiException.unknown(e);
    }
  }

  List<Meal> _parseMealList(String body) {
    try {
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final list    = decoded['meals'] as List<dynamic>?;
      
      if (list == null) {
        print('DEBUG: No meals found in API response');
        return const [];
      }
      
      print('DEBUG: Found ${list.length} meals in API response');
      return list
          .map((e) => Meal.fromJson(e as Map<String, dynamic>))
          .toList(growable: false);
    } on ApiException {
      rethrow;
    } on FormatException catch (e) {
      throw ApiException.badFormat(originalError: e);
    } on TypeError catch (e) {
      throw ApiException.badFormat(originalError: e);
    } catch (e) {
      throw ApiException.unknown(e);
    }
  }

  Meal _parseSingleMeal(String body) {
    try {
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final list    = decoded['meals'] as List<dynamic>?;
      if (list == null || list.isEmpty) {
        throw ApiException.badFormat(
            originalError: 'lookup.php: returned empty meals list');
      }
      return Meal.fromJson(list.first as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } on FormatException catch (e) {
      throw ApiException.badFormat(originalError: e);
    } on TypeError catch (e) {
      throw ApiException.badFormat(originalError: e);
    } catch (e) {
      throw ApiException.unknown(e);
    }
  }
}