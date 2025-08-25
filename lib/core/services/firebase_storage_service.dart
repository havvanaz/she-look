import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseStorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Dosya yükle
  Future<String> uploadFile(File file, String uid, String fileName) async {
    try {
      final ref = _storage.ref('users/$uid/$fileName');
      await ref.putFile(file);
      return await ref.getDownloadURL();
    } catch (e) {
      throw Exception('Dosya yükleme başarısız: $e');
    }
  }

  /// Saç stili resmi yükle
  Future<String> uploadHairstyleImage(
    File imageFile,
    String uid,
    String style,
    String color,
  ) async {
    try {
      // Güvenlik kontrolleri
      if (!await imageFile.exists()) {
        throw Exception('Dosya bulunamadı');
      }

      final fileSize = await imageFile.length();
      if (fileSize > 10 * 1024 * 1024) {
        // 10MB limit
        throw Exception('Dosya boyutu çok büyük (max: 10MB)');
      }

      // Dosya uzantısı kontrolü
      final fileName = imageFile.path.split('/').last.toLowerCase();
      if (!fileName.endsWith('.jpg') &&
          !fileName.endsWith('.jpeg') &&
          !fileName.endsWith('.png') &&
          !fileName.endsWith('.gif')) {
        throw Exception('Desteklenmeyen dosya formatı');
      }

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final safeFileName = 'hairstyle_${style}_${color}_$timestamp.jpg';

      final ref = _storage.ref('users/$uid/hairstyles/$safeFileName');
      await ref.putFile(imageFile);

      print('✅ Resim yüklendi: $safeFileName (${fileSize} bytes)');
      return await ref.getDownloadURL();
    } catch (e) {
      print('❌ Resim yükleme hatası: $e');
      throw Exception('Saç stili resmi yükleme başarısız: $e');
    }
  }

  /// Dosya sil
  Future<void> deleteFile(String fileUrl) async {
    try {
      final ref = _storage.refFromURL(fileUrl);
      await ref.delete();
    } catch (e) {
      throw Exception('Dosya silme başarısız: $e');
    }
  }
}
