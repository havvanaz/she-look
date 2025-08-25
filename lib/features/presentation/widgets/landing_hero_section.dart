import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../pages/onboarding_page.dart';
import 'landing_hairstyle_showcase.dart';
import 'landing_demo_modal.dart';

class LandingHeroSection extends StatelessWidget {
  const LandingHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => Container(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.06, // Responsive padding
          vertical: MediaQuery.of(context).size.height * 0.07, // Responsive padding
        ),
        child: Column(
          children: [
            // Ana Başlık
            Text(
              'She Look ile Saç Stilinizi Keşfedin',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 48,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Alt Başlık
            Text(
              'Fotoğrafınızı yükleyin, yapay zeka teknolojisi ile farklı saç stillerini deneyin ve en uygun olanı bulun.',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 20,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
            ),
            const SizedBox(height: 40),

            // Saç Stilleri Görselleri
            const LandingHairstyleShowcase(),
            const SizedBox(height: 40),

            // Demo ve Hemen Dene Butonları
            Wrap(
              spacing: 16,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                // Demo İzle Butonu
                OutlinedButton.icon(
                  onPressed: () {
                    // Demo video modal'ı açılacak
                    LandingDemoModal.show(context);
                  },
                  icon: const Icon(Icons.play_circle_outline, size: 18),
                  label: const Text('Demo İzle'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.secondaryBlue,
                    side: BorderSide(color: AppTheme.secondaryBlue),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),

                // Hemen Dene Butonu
                FilledButton.icon(
                  onPressed: () {
                    // Onboarding sayfasına geç
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OnboardingPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.rocket_launch, size: 18),
                  label: const Text('Hemen Dene'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.primaryBlue,
                    foregroundColor: AppTheme.pureWhite,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 4,
                    shadowColor: AppTheme.primaryBlue.withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
