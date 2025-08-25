import 'package:flutter/material.dart';

class HairColors {
  // Renk paleti
  static const List<Color> colors = [
    Color(0xFF000000), // Siyah
    Color(0xFF3D2B1F), // Koyu Kahve
    Color(0xFF5D4037), // Çikolata
    Color(0xFF8D6E63), // Kahve
    Color(0xFF6A4C93), // Mor
    Color(0xFF8E24AA), // Kızıl
    Color(0xFFD7CCC8), // Kumral
    Color(0xFFFFD54F), // Altın
    Color(0xFFFFEB3B), // Sarı
    Color(0xFFF5F5F5), // Açık
    Color(0xFFE0E0E0), // Platin
  ];

  // Renk resimleri
  static const List<String> colorImages = [
    'assets/color_pictures/siyah_sac.png',
    'assets/color_pictures/koyu_kahve.png',
    'assets/color_pictures/cikolata_kahve.png',
    'assets/color_pictures/kahve.png',
    'assets/color_pictures/mor.png',
    'assets/color_pictures/kizil.png',
    'assets/color_pictures/kumral.png',
    'assets/color_pictures/altın_kumral.png',
    'assets/color_pictures/sari.png',
    'assets/color_pictures/altın_kumral.png', // Açık için altın kumral kullan
    'assets/color_pictures/platin.png',
  ];

  // Renk etiketleri (Sadece Türkçe)
  static const List<String> colorLabels = [
    'Siyah',
    'Koyu Kahve',
    'Çikolata',
    'Kahve',
    'Mor',
    'Kızıl',
    'Kumral',
    'Altın',
    'Sarı',
    'Açık',
    'Platin',
  ];

  // API'de kullanılan renk isimleri
  static const List<String> apiColorNames = [
    'black',
    'brown',
    'brown',
    'brown',
    'purple',
    'red',
    'brown',
    'blonde',
    'blonde',
    'blonde',
    'blonde',
  ];

  // Renk sayısını döndür
  static int get count => colors.length;

  // Renk rengini index ile al
  static Color getColor(int index) => colors[index];

  // Renk etiketini index ile al
  static String getLabel(int index) => colorLabels[index];

  // API renk ismini index ile al
  static String getApiName(int index) => apiColorNames[index];

  // Renk rengini API ismine çevir
  static String getColorName(Color color) {
    final index = colors.indexOf(color);
    if (index != -1) {
      return apiColorNames[index];
    }
    return 'brown'; // Varsayılan olarak kahve
  }

  // API ismini renk rengine çevir
  static Color? getColorByApiName(String apiName) {
    final index = apiColorNames.indexOf(apiName);
    if (index != -1) {
      return colors[index];
    }
    return null;
  }
}
