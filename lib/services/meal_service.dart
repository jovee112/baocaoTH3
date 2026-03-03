import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meal.dart';

class MealService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Meal>> fetchMeals() async {
    final uri = Uri.parse('$_baseUrl/search.php?f=b');

    try {
      final response = await http.get(uri).timeout(
            const Duration(seconds: 10),
          );

      if (response.statusCode != 200) {
        throw Exception('Lỗi API: ${response.statusCode}');
      }

      final Map<String, dynamic> data = jsonDecode(response.body);
      final List<dynamic>? items = data['meals'] as List<dynamic>?;

      if (items == null) {
        return [];
      }

      return items
          .map((item) => Meal.fromJson(item as Map<String, dynamic>))
          .toList();
    } on TimeoutException {
      throw Exception('Timeout khi kết nối. Vui lòng thử lại.');
    } catch (e) {
      throw Exception('Không thể tải dữ liệu. Vui lòng thử lại.');
    }
  }
}
