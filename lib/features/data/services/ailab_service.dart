import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:path/path.dart' as p;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../../core/utils/image_preprocessor.dart';

class AILabService {
  late final Dio _dio;

  AILabService() {
    // API anahtarını environment variable'dan al
    final apiKey = dotenv.env['AILAB_API_KEY'] ?? 
                   Platform.environment['AILAB_API_KEY'] ?? 
                   'fallback_key_for_development';
    
    if (apiKey == 'fallback_key_for_development') {
      print('⚠️ UYARI: AILAB_API_KEY bulunamadı. .env dosyasını kontrol edin.');
    }
    
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://www.ailabapi.com/api/',
        headers: {'ailabapi-api-key': apiKey.trim()},
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 120),
        validateStatus: (s) => s != null && s < 500,
      ),
    );
    // HttpClient ayarı
    final adapter = _dio.httpClientAdapter as IOHttpClientAdapter;
    adapter.createHttpClient = () {
      final c = HttpClient();
      c.userAgent = 'Dart/Flutter AILabClient';
      c.connectionTimeout = const Duration(seconds: 30);
      c.badCertificateCallback = (cert, host, port) =>
          host == 'www.ailabapi.com';
      return c;
    };

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (o, h) {
          debugPrint('➡️ ${o.method} ${o.uri}');
          h.next(o);
        },
        onResponse: (r, h) {
          debugPrint('✅ ${r.statusCode} ${r.requestOptions.uri}');
          if (kDebugMode) debugPrint('✅ Data: ${r.data}');
          h.next(r);
        },
        onError: (e, h) {
          debugPrint('❌ DioError type: ${e.type}');
          debugPrint('❌ DioError error: ${e.error}');
          debugPrint('❌ URL: ${e.requestOptions.uri}');
          debugPrint('❌ Resp: ${e.response?.statusCode} ${e.response?.data}');
          h.next(e);
        },
      ),
    );
  }

  /// Pro API: Task başlat
  Future<String> createTask({
    required String imagePath,
    required String hairStyle,
    String? color,
    int imageSize = 1,
  }) async {
    // 1) Resmi boyutla
    final File prepared = await ImagePreprocessor.ensureMax1999(
      File(imagePath),
      maxSide: 1200,
      quality: 75,
    );

    // 2) Form verisi — Pro API dokümanına göre
    final form = FormData.fromMap({
      'task_type': 'async', // ✅ Zorunlu
      'auto': 1, // ✅ Zorunlu
      'image': await MultipartFile.fromFile(
        prepared.path,
        filename: p.basename(prepared.path),
      ),
      'hair_style': hairStyle, // ✅ Zorunlu
      if (color != null && color.isNotEmpty) 'color': color, // Opsiyonel
      'image_size': imageSize.clamp(1, 4), // Opsiyonel
    });

    debugPrint('🔍 Form Data:');
    debugPrint('- image: ${prepared.path}');
    debugPrint('- hair_style: $hairStyle');
    debugPrint('- color: ${color ?? "Yok"}');
    debugPrint('- prepared file size: ${await prepared.length()} bytes');

    // 3) Doğru endpoint - Pro API
    final res = await _dio.post(
      'portrait/effects/hairstyle-editor-pro', // ✅ DOĞRU ENDPOINT
      data: form,
    );

    // 4) Başarılı cevap: task_id
    if (res.statusCode == 200 &&
        res.data is Map &&
        res.data['error_code'] == 0 &&
        res.data['task_id'] != null) {
      // ✅ 'data' kaldırıldı
      return res.data['task_id'].toString();
    }

    // 5) Anlamlı hata mesajı
    final code = res.data is Map ? res.data['error_code'] : null;
    final msg = res.data is Map
        ? (res.data['error_msg'] ?? res.data['message'])
        : null;
    throw Exception(
      'createTask failed: HTTP ${res.statusCode}, code=$code, msg=$msg, data=${res.data}',
    );
  }

  /// Task sonucunu sorgula
  Future<List<String>> queryResult(String taskId) async {
    debugPrint('🔍 Task sorgulanıyor: $taskId');

    final res = await _dio.get(
      'common/query-async-task-result',
      queryParameters: {'task_id': taskId}, // ✅ Query parameter olarak
    );

    debugPrint('📡 Query response: ${res.statusCode}');
    if (kDebugMode) debugPrint('📡 Query data: ${res.data}');

    if (res.statusCode == 200 &&
        res.data is Map &&
        res.data['error_code'] == 0) {
      final status = res.data['task_status'];
      debugPrint('📊 Task status: $status');

      if (status == 2) {
        // ✅ Tamamlandı
        final List imgs = res.data['data']?['images'] ?? [];
        debugPrint('🎯 ${imgs.length} resim bulundu');
        return imgs.map((e) => e.toString()).toList();
      } else {
        debugPrint('⏳ Task henüz tamamlanmadı (status: $status)');
        return const []; // 0/1: kuyrukta/işleniyor
      }
    }

    final code = res.data is Map ? res.data['error_code'] : null;
    final msg = res.data is Map
        ? (res.data['error_msg'] ?? res.data['message'])
        : null;
    debugPrint('❌ Query failed: $code - $msg');
    throw Exception(
      'queryResult failed: HTTP ${res.statusCode}, code=$code, msg=$msg, data=${res.data}',
    );
  }
}
