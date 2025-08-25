import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';

class DownloadService {
  static final Dio _dio = Dio();

  /// Resmi indir ve galeriye kaydet
  static Future<bool> downloadImage(String imageUrl, String fileName) async {
    try {
      debugPrint('🔍 İndirme başlatılıyor: $imageUrl');

      // İzinleri kontrol et
      if (!await _checkPermissions()) {
        debugPrint('❌ İzinler reddedildi');
        return false;
      }

      debugPrint('✅ İzinler onaylandı');

      // Resmi indir
      final response = await _dio.get(
        imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );

      if (response.statusCode != 200) {
        throw Exception('Resim indirilemedi');
      }

      final bytes = response.data as Uint8List;

      // Dosyayı kaydet
      final savedPath = await _saveImage(bytes, fileName);

      if (savedPath != null) {
        return true;
      }

      return false;
    } catch (e) {
      debugPrint('İndirme hatası: $e');
      return false;
    }
  }

  /// Gerekli izinleri kontrol et
  static Future<bool> _checkPermissions() async {
    if (Platform.isAndroid) {
      // Android 11+ için daha modern izin yaklaşımı
      if (await _isAndroid11OrHigher()) {
        // Android 11+ için storage izni gerekmez
        return true;
      } else {
        // Eski Android sürümleri için storage izni
        final status = await Permission.storage.status;
        if (status.isDenied) {
          final result = await Permission.storage.request();
          return result.isGranted;
        }
        return status.isGranted;
      }
    } else if (Platform.isIOS) {
      // iOS için galeri izni
      final status = await Permission.photos.status;
      if (status.isDenied) {
        final result = await Permission.photos.request();
        return result.isGranted;
      }
      return status.isGranted;
    }
    return true;
  }

  /// Android sürümünü kontrol et
  static Future<bool> _isAndroid11OrHigher() async {
    if (Platform.isAndroid) {
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;
      return androidInfo.version.sdkInt >= 30; // Android 11 = API 30
    }
    return false;
  }

  /// Resmi dosya sistemine kaydet
  static Future<String?> _saveImage(Uint8List bytes, String fileName) async {
    try {
      Directory? directory;

      if (Platform.isAndroid) {
        // Android için Downloads klasörü
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          directory = await getExternalStorageDirectory();
        }
      } else if (Platform.isIOS) {
        // iOS için Documents klasörü
        directory = await getApplicationDocumentsDirectory();
      }

      if (directory == null) {
        throw Exception('Dizin bulunamadı');
      }

      // Dosya adını temizle
      final cleanFileName = _cleanFileName(fileName);
      final filePath = '${directory.path}/$cleanFileName';

      final file = File(filePath);
      await file.writeAsBytes(bytes);

      debugPrint('Resim kaydedildi: $filePath');
      return filePath;
    } catch (e) {
      debugPrint('Dosya kaydetme hatası: $e');
      return null;
    }
  }

  /// Dosya adını temizle
  static String _cleanFileName(String fileName) {
    // Türkçe karakterleri ve özel karakterleri temizle
    String cleanName = fileName
        .replaceAll(RegExp(r'[ğ]'), 'g')
        .replaceAll(RegExp(r'[ü]'), 'u')
        .replaceAll(RegExp(r'[ş]'), 's')
        .replaceAll(RegExp(r'[ı]'), 'i')
        .replaceAll(RegExp(r'[ö]'), 'o')
        .replaceAll(RegExp(r'[ç]'), 'c')
        .replaceAll(RegExp(r'[Ğ]'), 'G')
        .replaceAll(RegExp(r'[Ü]'), 'U')
        .replaceAll(RegExp(r'[Ş]'), 'S')
        .replaceAll(RegExp(r'[I]'), 'I')
        .replaceAll(RegExp(r'[Ö]'), 'O')
        .replaceAll(RegExp(r'[Ç]'), 'C')
        .replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_')
        .replaceAll(RegExp(r'_+'), '_');

    // Zaman damgası ekle
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return '${cleanName}_$timestamp.jpg';
  }

  /// Dosya boyutunu formatla
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}
