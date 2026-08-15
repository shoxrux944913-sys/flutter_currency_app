import 'package:dio/dio.dart';
import 'package:flutter_training_project/data/money_model.dart';

class MoneyDataSource {

  MoneyDataSource._() {
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      )
    );
  }
  static final MoneyDataSource instance = MoneyDataSource._();

  final Dio dio = Dio(BaseOptions(
   baseUrl: 'https://cbu.uz/ru/arkhiv-kursov-valyut/json/',
   connectTimeout: Duration(seconds: 5),
  )
  );

  Future<List<MoneyModel>> getAllMoneys() async {
    try {
      final response = await dio.get('');
      final List<dynamic> data = response.data;
      return data.map((json) => MoneyModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Malumotlar kelmadi $e');
    }
  }
}

