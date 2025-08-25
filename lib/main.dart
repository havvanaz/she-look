import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/config/firebase_options.dart';
import 'core/di/injector.dart';
import 'core/theme/app_theme.dart';
import 'features/presentation/pages/landing_page.dart';
import 'core/services/firebase_auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // .env dosyasını yükle
  await dotenv.load(fileName: ".env");

  // Firebase'i başlat
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Dependency injection'ı kur
  setupDI();

  // Anonim login
  try {
    await getIt<FirebaseAuthService>().signInAnonymously();
    print('✅ Anonim giriş başarılı');
  } catch (e) {
    print('❌ Anonim giriş hatası: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'She Look - Saç Stili Deneme',
      theme: AppTheme.darkTheme,
      home: const LandingPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
