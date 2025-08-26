import 'dart:io';
import 'package:dio/dio.dart';
import '../models/bacteria_model.dart';

class ApiService {
  final Dio _dio = Dio();

  // Get base URL berdasarkan platform
  String get baseUrl {
    if (Platform.isAndroid) {
      return 'http://10.0.2.2:8000/api'; // Untuk Android emulator
    } else if (Platform.isIOS) {
      return 'http://localhost:8000/api'; // Untuk iOS
    } else {
      return 'http://localhost:8000/api'; // Untuk Windows, Linux, macOS desktop
    }
  }

  ApiService() {
    _dio.options.baseUrl = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);

    // Tambahkan interceptor untuk logging
    _dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    ));
  }

  // Get semua bakteri
  Future<List<Bacteria>> getAllBacteria() async {
    try {
      final response = await _dio.get('/bacteria/');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data['results'] ?? response.data;
        return data.map((json) => Bacteria.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load bacteria');
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.message}');
    }
  }

  // Get bakteri by ID
  Future<Bacteria> getBacteriaById(int id) async {
    try {
      final response = await _dio.get('/bacteria/$id/');
      if (response.statusCode == 200) {
        return Bacteria.fromJson(response.data);
      } else {
        throw Exception('Failed to load bacteria details');
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.message}');
    }
  }

  // Get bakteri baik
  Future<List<Bacteria>> getGoodBacteria() async {
    try {
      final response = await _dio.get('/bacteria/bacteria_baik/');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Bacteria.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load good bacteria');
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.message}');
    }
  }

  // Get bakteri jahat
  Future<List<Bacteria>> getBadBacteria() async {
    try {
      final response = await _dio.get('/bacteria/bacteria_jahat/');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Bacteria.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load bad bacteria');
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.message}');
    }
  }

  // Get bakteri berdasarkan bentuk
  Future<List<Bacteria>> getBacteriaByShape(String shape) async {
    try {
      final response = await _dio.get('/bacteria/bentuk_bakteri/?bentuk=$shape');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Bacteria.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load bacteria by shape');
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.message}');
    }
  }

  // Search bakteri
  Future<List<Bacteria>> searchBacteria(String query) async {
    try {
      final response = await _dio.get('/bacteria/?search=$query');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data['results'] ?? response.data;
        return data.map((json) => Bacteria.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search bacteria');
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.message}');
    }
  }
}