import 'package:flutter/material.dart';
import '../../domain/entities/tryon_image.dart';
import 'image_viewer_modal.dart';

class ImageCard extends StatelessWidget {
  final TryOnImage img;
  const ImageCard(this.img, {super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Resmi büyük modal'da göster
        ImageViewerModal.show(
          context,
          img.generatedImageUrl,
          'Oluşturulan Saç Stili',
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 4,
        shadowColor: Colors.black.withValues(alpha: 0.2),
        child: Stack(
          children: [
            // Resim
            Ink.image(
              image: NetworkImage(img.generatedImageUrl),
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),

            // Büyütme ikonu overlay
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.zoom_in, color: Colors.white, size: 16),
              ),
            ),

            // Tıklama efekti
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    ImageViewerModal.show(
                      context,
                      img.generatedImageUrl,
                      'Oluşturulan Saç Stili',
                    );
                  },
                  splashColor: Colors.white.withValues(alpha: 0.3),
                  highlightColor: Colors.white.withValues(alpha: 0.1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
