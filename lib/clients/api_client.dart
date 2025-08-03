import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// HTTP API 통신을 담당하는 클라이언트
class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  ApiClient._internal();

  /// API 기본 URL
  String get baseUrl => dotenv.env['API_BASE_URL'] ?? 'https://api.example.com';

  /// GET 요청 처리
  Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      if (kDebugMode) {
        print('GET 요청: $baseUrl$endpoint');
      }

      // 임시 응답 데이터
      return {'status': 'success', 'data': {}};
    } catch (e) {
      throw Exception('API 요청 실패: $e');
    }
  }

  /// POST 요청 처리
  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      if (kDebugMode) {
        print('POST 요청: $baseUrl$endpoint');
        print('데이터: $data');
      }

      // 임시 응답 데이터
      return {'status': 'success', 'data': data};
    } catch (e) {
      throw Exception('API 요청 실패: $e');
    }
  }

  /// PUT 요청 처리
  Future<Map<String, dynamic>> put(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      if (kDebugMode) {
        print('PUT 요청: $baseUrl$endpoint');
        print('데이터: $data');
      }

      // 임시 응답 데이터
      return {'status': 'success', 'data': data};
    } catch (e) {
      throw Exception('API 요청 실패: $e');
    }
  }

  /// DELETE 요청 처리
  Future<Map<String, dynamic>> delete(String endpoint) async {
    try {
      if (kDebugMode) {
        print('DELETE 요청: $baseUrl$endpoint');
      }

      // 임시 응답 데이터
      return {'status': 'success', 'message': '삭제 완료'};
    } catch (e) {
      throw Exception('API 요청 실패: $e');
    }
  }
}
