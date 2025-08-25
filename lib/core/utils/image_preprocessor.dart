import 'dart:io';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

class ImagePreprocessor {
  static Future<File> ensureMax1999(
    File input, {
    int maxSide = 1200,
    int quality = 75,
  }) async {
    final bytes = await input.readAsBytes();
    final decoded = img.decodeImage(bytes);
    if (decoded == null) throw Exception('Görsel okunamadı');

    img.Image processed = img.bakeOrientation(decoded);

    if (processed.width > maxSide || processed.height > maxSide) {
      final scale =
          maxSide /
          (processed.width > processed.height
              ? processed.width
              : processed.height);
      processed = img.copyResize(
        processed,
        width: (processed.width * scale).round(),
        height: (processed.height * scale).round(),
        interpolation: img.Interpolation.linear,
      );
    }

    final jpg = img.encodeJpg(processed, quality: quality);
    final dir = await Directory.systemTemp.createTemp('tryon_');
    final out = File(p.join(dir.path, 'upload.jpg'));
    await out.writeAsBytes(jpg, flush: true);
    return out;
  }
}
