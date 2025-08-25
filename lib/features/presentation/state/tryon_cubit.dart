import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/tryon_image.dart';
import '../../domain/usecases/generate_hairstyle.dart';
import '../../../core/di/injector.dart';
import '../../../core/services/firebase_auth_service.dart';
import '../../../core/services/firebase_storage_service.dart';
import '../../../core/services/firestore_service.dart';
import 'dart:io';

class TryOnState {
  final bool loading;
  final List<TryOnImage> images;
  final String? error;
  const TryOnState({this.loading = false, this.images = const [], this.error});
  TryOnState copy({bool? loading, List<TryOnImage>? images, String? error}) =>
      TryOnState(
        loading: loading ?? this.loading,
        images: images ?? this.images,
        error: error,
      );
}

class TryOnCubit extends Cubit<TryOnState> {
  final GenerateHairstyle generate;
  TryOnCubit(this.generate) : super(const TryOnState());

  Future<void> run({
    required String imagePath,
    required String hairStyle,
    String? color,
  }) async {
    try {
      emit(state.copy(loading: true, error: null));

      // AI ile saç stili oluştur
      final images = await generate(
        imagePath: imagePath,
        hairStyle: hairStyle,
        color: color,
      );

      // Firebase'e kaydet
      if (images.isNotEmpty) {
        await _saveToFirebase(images.first, hairStyle, color);
      }

      emit(state.copy(loading: false, images: images));
    } catch (e) {
      emit(state.copy(loading: false, error: e.toString()));
    }
  }

  Future<void> _saveToFirebase(
    TryOnImage image,
    String style,
    String? color,
  ) async {
    try {
      final auth = getIt<FirebaseAuthService>();
      final storage = getIt<FirebaseStorageService>();
      final store = getIt<FirestoreService>();

      final user = auth.currentUser;
      if (user == null) {
        print('❌ Kullanıcı giriş yapmamış');
        return;
      }

      final uid = user.uid;

      // Resmi Storage'a yükle
      final file = File(image.generatedImageUrl);
      if (await file.exists()) {
        final url = await storage.uploadHairstyleImage(
          file,
          uid,
          style,
          color ?? 'default',
        );

        // Firestore'a kaydet
        await store.saveHairstyle(
          uid: uid,
          imageUrl: url,
          style: style,
          color: color,
        );

        print('✅ Firebase\'e kaydedildi: $style - $color');
      }
    } catch (e) {
      print('❌ Firebase kaydetme hatası: $e');
    }
  }
}
