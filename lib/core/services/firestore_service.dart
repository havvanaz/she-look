import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Saç stili kaydet
  Future<void> saveHairstyle({
    required String uid,
    required String imageUrl,
    required String style,
    String? color,
  }) async {
    try {
      // Güvenlik kontrolleri
      if (uid.isEmpty) {
        throw Exception('Geçersiz kullanıcı ID');
      }

      if (imageUrl.isEmpty) {
        throw Exception('Geçersiz resim URL');
      }

      if (style.isEmpty) {
        throw Exception('Geçersiz saç stili');
      }

      // Firestore'a kaydet
      final docRef = await _firestore
          .collection('users')
          .doc(uid)
          .collection('hairstyles')
          .add({
            'imageUrl': imageUrl,
            'style': style,
            'color': color,
            'createdAt': FieldValue.serverTimestamp(),
            'updatedAt': FieldValue.serverTimestamp(),
          });

      print('✅ Saç stili kaydedildi: ${docRef.id}');
    } catch (e) {
      print('❌ Saç stili kaydetme hatası: $e');
      throw Exception('Saç stili kaydetme başarısız: $e');
    }
  }

  /// Kullanıcının saç stillerini getir
  Future<List<Map<String, dynamic>>> getUserHairstyles(String uid) async {
    try {
      // Security checks
      if (uid.isEmpty) {
        throw Exception('Geçersiz kullanıcı ID');
      }

      final querySnapshot = await _firestore
          .collection('users')
          .doc(uid)
          .collection('hairstyles')
          .orderBy('createdAt', descending: true)
          .get();

      final hairstyles = querySnapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'id': doc.id,
          'imageUrl': data['imageUrl'] ?? '',
          'style': data['style'] ?? '',
          'color': data['color'] ?? '',
          'createdAt': data['createdAt'],
          'updatedAt': data['updatedAt'],
        };
      }).toList();

      print('✅ ${hairstyles.length} saç stili getirildi');
      return hairstyles;
    } catch (e) {
      print('❌ Saç stilleri getirme hatası: $e');
      throw Exception('Saç stilleri getirme başarısız: $e');
    }
  }

  /// Saç stili sil
  Future<void> deleteHairstyle(String uid, String hairstyleId) async {
    try {
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('hairstyles')
          .doc(hairstyleId)
          .delete();
    } catch (e) {
      throw Exception('Saç stili silme başarısız: $e');
    }
  }

  /// Kullanıcı dokümanı oluştur/güncelle
  Future<void> createOrUpdateUser(
    String uid,
    Map<String, dynamic> userData,
  ) async {
    try {
      await _firestore
          .collection('users')
          .doc(uid)
          .set(userData, SetOptions(merge: true));
    } catch (e) {
      throw Exception('Kullanıcı kaydetme başarısız: $e');
    }
  }
}
