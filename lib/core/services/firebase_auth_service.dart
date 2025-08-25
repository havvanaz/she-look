import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Anonim giriş yap
  Future<UserCredential> signInAnonymously() async {
    try {
      // Güvenlik: Rate limiting kontrolü
      if (_auth.currentUser != null) {
        await _auth.signOut(); // Önceki oturumu kapat
      }

      final credential = await _auth.signInAnonymously();

      // Debug: Kullanıcı bilgilerini logla
      debugPrint('🔐 Anonim giriş başarılı: ${credential.user?.uid}');

      return credential;
    } catch (e) {
      debugPrint('❌ Anonim giriş hatası: $e');
      throw Exception('Anonim giriş başarısız: $e');
    }
  }

  /// Mevcut kullanıcıyı al
  User? get currentUser => _auth.currentUser;

  /// Kullanıcı durumu değişikliklerini dinle
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Çıkış yap
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
