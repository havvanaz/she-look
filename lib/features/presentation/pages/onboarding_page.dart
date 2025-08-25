import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injector.dart';
import '../../../core/theme/app_theme.dart';
import '../../domain/usecases/generate_hairstyle.dart';
import '../state/tryon_cubit.dart';
import 'homepage.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingItem> _onboardingItems = [
    OnboardingItem(
      title: 'Saç Stilinizi Deneyin',
      description:
          'Fotoğrafınızı yükleyin ve farklı saç stillerini nasıl göründüğünü keşfedin.',
      icon: Icons.face_retouching_natural,
      color: AppTheme.primaryBlue,
    ),
    OnboardingItem(
      title: 'Fotoğraf Gereksinimleri',
      description:
          'En iyi sonuç için: Yüzünüz fotoğrafın %20-30\'unu kaplamalı, öne bakmalı ve 200x200px ile 1999x1999px arasında olmalı.',
      icon: Icons.photo_camera,
      color: AppTheme.warning,
    ),
    OnboardingItem(
      title: 'Renk Seçenekleri',
      description:
          'Siyah, kahve, mor, kızıl ve daha fazla renk seçeneği ile saç renginizi değiştirin.',
      icon: Icons.palette,
      color: AppTheme.secondaryBlue,
    ),
    OnboardingItem(
      title: 'Hızlı ve Kolay',
      description:
          'Sadece birkaç tıklama ile profesyonel saç stili görselleri elde edin.',
      icon: Icons.flash_on,
      color: AppTheme.accentBlue,
    ),
    OnboardingItem(
      title: 'Başlayalım!',
      description:
          'Artık kendi saç stilinizi oluşturmaya hazırsınız. Hemen deneyin!',
      icon: Icons.rocket_launch,
      color: AppTheme.success,
    ),
    OnboardingItem(
      title: 'İpuçları ve Uyarılar',
      description:
          '📱 Yüksek kaliteli fotoğraf kullanın\n👤 Yüzünüz net ve aydınlık olsun\n🚫 Gözlük, şapka gibi aksesuarları çıkarın\n💡 Doğal ışıkta çekilmiş fotoğraflar daha iyi sonuç verir',
      icon: Icons.lightbulb,
      color: AppTheme.info,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _onboardingItems.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _goToMainApp();
    }
  }

  void _goToMainApp() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => BlocProvider(
          create: (context) => TryOnCubit(getIt<GenerateHairstyle>()),
          child: const HomePage(),
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextButton(
                  onPressed: _goToMainApp,
                  child: Text(
                    'Atla',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),

            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _onboardingItems.length,
                itemBuilder: (context, index) {
                  final item = _onboardingItems[index];
                  return _buildOnboardingItem(item);
                },
              ),
            ),

            // Bottom section with indicators and buttons
            _buildBottomSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingItem(OnboardingItem item) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon container
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: item.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(60),
              border: Border.all(
                color: item.color.withValues(alpha: 0.3),
                width: 2,
              ),
            ),
            child: Icon(item.icon, size: 60, color: item.color),
          ),
          const SizedBox(height: 40),

          // Title
          Text(
            item.title,
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),

          // Description
          item.title == 'İpuçları ve Uyarılar'
              ? Column(
                  children: item.description
                      .split('\n')
                      .map(
                        (line) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Text(
                            line,
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 16,
                              height: 1.3,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                      .toList(),
                )
              : Text(
                  item.description,
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 18,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Container(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        children: [
          // Page indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _onboardingItems.length,
              (index) => _buildPageIndicator(index),
            ),
          ),
          const SizedBox(height: 40),

          // Next/Get Started button
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _nextPage,
              style: FilledButton.styleFrom(
                backgroundColor: _currentPage == _onboardingItems.length - 1
                    ? AppTheme.success
                    : AppTheme.primaryBlue,
                foregroundColor: AppTheme.pureWhite,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                _currentPage == _onboardingItems.length - 1
                    ? 'Başlayalım!'
                    : 'Devam Et',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator(int index) {
    final isActive = index == _currentPage;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 24 : 12,
      height: 12,
      decoration: BoxDecoration(
        color: isActive ? AppTheme.primaryBlue : AppTheme.mediumGray,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}

class OnboardingItem {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  OnboardingItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}
