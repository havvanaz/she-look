import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class LandingHairstyleShowcase extends StatelessWidget {
  const LandingHairstyleShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> hairstyles = [
      {'name': 'Bob Kesim', 'image': 'assets/styles_pictures/bob_kesim.png'},
      {'name': 'At Kuyruğu', 'image': 'assets/styles_pictures/at_kugrugu.png'},
      {'name': 'Uzun Düz', 'image': 'assets/styles_pictures/uzun_duz.png'},
      {
        'name': 'Kıvırcık Bob',
        'image': 'assets/styles_pictures/kıvırcık_bob.png',
      },
      {
        'name': 'Uzun Dalgalı',
        'image': 'assets/styles_pictures/uzun_dalgalı.png',
      },
      {'name': 'Pixie', 'image': 'assets/styles_pictures/pixie.png'},
      {
        'name': 'Kısa Düzenli Bob',
        'image': 'assets/styles_pictures/kısa_duzenli_bob.png',
      },
    ];

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.25, // Responsive height
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: hairstyles.length,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final style = hairstyles[index];
          return Container(
            margin: const EdgeInsets.only(right: 16),
            child: Column(
              children: [
                // Saç Stili Resmi
                Container(
                  width:
                      MediaQuery.of(context).size.width *
                      0.25, // Responsive width
                  height:
                      MediaQuery.of(context).size.width *
                      0.25, // Responsive height
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.pureBlack.withValues(alpha: 0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(style['image']!, fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(height: 12),

                // Saç Stili Adı
                Text(
                  style['name']!,
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

