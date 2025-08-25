import 'package:flutter/material.dart';

class HairStyles {
  // API'de kullanılan stil isimleri (İngilizce)
  static const List<String> apiStyles = [
    'ShortNeatBob',
    'PixieCut',
    'LongWavy',
    'BobCut',
    'CurlyBob',
    'LongStraight',
    'Ponytail',
  ];

  // Türkçe stil açıklamaları
  static const List<String> styleDescriptions = [
    'Kısa Düzenli Bob',
    'Pixie Kesimi',
    'Uzun Dalgalı',
    'Bob Kesimi',
    'Kıvırcık Bob',
    'Uzun Düz',
    'At Kuyruğu',
  ];

  // Her stil için icon
  static IconData getStyleIcon(String style) {
    switch (style) {
      case 'ShortNeatBob':
        return Icons.face;
      case 'PixieCut':
        return Icons.face_retouching_natural;
      case 'LongWavy':
        return Icons.waves;
      case 'BobCut':
        return Icons.face_3;
      case 'CurlyBob':
        return Icons.face_4;
      case 'LongStraight':
        return Icons.straighten;
      case 'Ponytail':
        return Icons.face_5;
      default:
        return Icons.face;
    }
  }

  // Stil sayısını döndür
  static int get count => apiStyles.length;

  // API stil ismini index ile al
  static String getApiStyle(int index) => apiStyles[index];

  // Türkçe açıklamayı index ile al
  static String getDescription(int index) => styleDescriptions[index];

  // Icon'u index ile al
  static IconData getIcon(int index) => getStyleIcon(apiStyles[index]);

  // Her stil için resim yolu
  static const List<String> styleImages = [
    'assets/styles_pictures/kısa_duzenli_bob.png',
    'assets/styles_pictures/pixie.png',
    'assets/styles_pictures/uzun_dalgalı.png',
    'assets/styles_pictures/bob_kesim.png',
    'assets/styles_pictures/kıvırcık_bob.png',
    'assets/styles_pictures/uzun_duz.png',
    'assets/styles_pictures/at_kugrugu.png',
  ];

  // Resim yolunu index ile al
  static String getImagePath(int index) => styleImages[index];
}
