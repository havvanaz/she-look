import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../widgets/landing_header.dart';
import '../widgets/landing_hero_section.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            const LandingHeader(),

            // Hero Section
            const LandingHeroSection(),

            // Özellikler (sonra ekleyeceğiz)
            SizedBox(height: MediaQuery.of(context).size.height * 0.12),

            // Demo Görseller (sonra ekleyeceğiz)
            SizedBox(height: MediaQuery.of(context).size.height * 0.12),

            // Footer (sonra ekleyeceğiz)
            SizedBox(height: MediaQuery.of(context).size.height * 0.12),
          ],
        ),
      ),
    );
  }
}
