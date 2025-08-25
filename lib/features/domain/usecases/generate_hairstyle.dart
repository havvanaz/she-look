import '../repositories/tryon_repository.dart';
import '../entities/tryon_image.dart';
import 'package:flutter/foundation.dart';

class GenerateHairstyle {
  final TryOnRepository _repository;

  GenerateHairstyle(this._repository);

  Future<List<TryOnImage>> call({
    required String imagePath,
    required String hairStyle,
    String? color,
  }) async {
    debugPrint('🚀 Task başlatılıyor...');
    final taskId = await _repository.createTask(
      imagePath: imagePath,
      hairStyle: hairStyle,
      color: color,
    );
    debugPrint('✅ Task ID alındı: $taskId');

    // Task sonucunu bekle ve döndür
    final started = DateTime.now();
    int attempt = 0;
    while (DateTime.now().difference(started) < const Duration(minutes: 2)) {
      attempt++;
      debugPrint('🔄 Deneme $attempt: Task sonucu sorgulanıyor...');
      
      await Future.delayed(const Duration(seconds: 3));
      final urls = await _repository.queryResult(taskId);
      debugPrint('📊 Sorgu sonucu: ${urls.length} URL bulundu');
      
      if (urls.isNotEmpty) {
        debugPrint('🎉 Başarılı! ${urls.length} resim alındı');
        return urls
            .map(
              (url) => TryOnImage(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                originalImageUrl: imagePath,
                generatedImageUrl: url,
                hairStyle: hairStyle,
                hairColor: color,
              ),
            )
            .toList();
      }
    }
    debugPrint('⏰ Timeout: Task 2 dakikada tamamlanamadı');
    throw Exception('Timeout: Task did not complete within 2 minutes');
  }
}
