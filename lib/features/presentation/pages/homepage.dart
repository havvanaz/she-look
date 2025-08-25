import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/hair_styles.dart';
import '../../../core/constants/hair_colors.dart';
import '../state/tryon_cubit.dart';
import '../widgets/image_card.dart';
import '../widgets/style_card.dart';
import '../widgets/color_palette_item.dart';
import 'onboarding_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedStyle;
  Color? selectedColor;
  File? imageFile;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final XFile? picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1998, // 2000 yerine 1998: yuvarlama/EXIF sürprizi olmasın
      maxHeight: 1998,
      imageQuality: 90, // boyutu da düşürür (<5–8 MB güvenli)
    );
    if (picked == null) return;

    // Debug: dosya boyutunu göster
    try {
      final bytes = await picked.readAsBytes();
      final fileSize = (bytes.lengthInBytes / (1024 * 1024)).toStringAsFixed(2);
      debugPrint('Picked: ~$fileSize MB');

      setState(() {
        imageFile = File(picked.path);
        // Fotoğraf seçildiğinde stil ve renk seçimini sıfırla
        selectedStyle = null;
        selectedColor = null;
      });

      // Fotoğraf yüklendikten sonra otomatik olarak saç stili seçimi bölümüne kaydır
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToStyleSection();
      });
    } catch (e) {
      debugPrint('Image size check error: $e');
      setState(() => imageFile = File(picked.path));
    }
  }

  void _scrollToStyleSection() {
    // ScrollController ekleyelim
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        400, // Saç stili seçimi bölümüne yaklaşık pozisyon
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  String _getUserFriendlyErrorMessage(String error) {
    if (error.contains('ERROR_NOT_ENOUGH_CREDITS') || error.contains('429')) {
      return 'API kredisi yetersiz. Lütfen daha sonra tekrar deneyin veya hesap durumunuzu kontrol edin.';
    }
    if (error.contains('timeout') || error.contains('Timeout')) {
      return 'İşlem zaman aşımına uğradı. Lütfen tekrar deneyin.';
    }
    if (error.contains('network') || error.contains('connection')) {
      return 'Ağ bağlantı hatası. İnternet bağlantınızı kontrol edin.';
    }
    if (error.contains('image') || error.contains('format')) {
      return 'Görsel formatı desteklenmiyor. Lütfen farklı bir fotoğraf deneyin.';
    }
    // Genel hata mesajı
    return 'Bir hata oluştu. Lütfen tekrar deneyin.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('She Look'),
        backgroundColor: AppTheme.backgroundSecondary,
        foregroundColor: AppTheme.textPrimary,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pushReplacement(
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      const OnboardingPage(),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                  transitionDuration: const Duration(milliseconds: 500),
                ),
              );
            },
            icon: const Icon(Icons.help_outline),
            tooltip: 'Yardım',
          ),
        ],
      ),
      body: Container(
        color: AppTheme.backgroundPrimary,
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: EdgeInsets.all(
            MediaQuery.of(context).size.width * 0.03,
          ), // Responsive padding
          child: Column(
            children: [
              // Fotoğraf Seçimi - EN ÜSTTE
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fotoğraf Seçimi',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: _pickImage,
                        icon: const Icon(Icons.photo),
                        label: const Text('Fotoğraf Seç'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.primaryBlue,
                          foregroundColor: AppTheme.pureWhite,
                        ),
                      ),
                      if (imageFile != null) ...[
                        OutlinedButton.icon(
                          onPressed: () => setState(() => imageFile = null),
                          icon: const Icon(Icons.clear, size: 16),
                          label: const Text('Temizle'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppTheme.error,
                            side: BorderSide(color: AppTheme.error),
                          ),
                        ),
                      ],
                    ],
                  ),

                  // Seçilen Fotoğraf
                  if (imageFile != null) ...[
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Seçilen Fotoğraf',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          '${(imageFile!.lengthSync() / (1024 * 1024)).toStringAsFixed(1)} MB',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade200,
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          imageFile!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Uyarı mesajı
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Colors.blue.shade600,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Fotoğraf seçildi! Şimdi saç stilini seçin ve isteğe bağlı olarak renk seçin.',
                              style: TextStyle(
                                color: Colors.blue.shade700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),

              const SizedBox(height: 24),

              // Saç Stili Seçimi
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Saç Stili Seçimi (Opsiyonel)',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.surfacePrimary,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.mediumGray),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.pureBlack.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: MediaQuery.of(context).size.width > 600
                            ? 4
                            : 3, // Responsive grid
                        childAspectRatio: 0.9,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: HairStyles.apiStyles.length,
                      itemBuilder: (context, index) {
                        return StyleCard(
                          styleName: HairStyles.apiStyles[index],
                          description: HairStyles.styleDescriptions[index],
                          isSelected:
                              selectedStyle == HairStyles.apiStyles[index],
                          onTap: () => setState(
                            () => selectedStyle = HairStyles.apiStyles[index],
                          ),
                          icon: HairStyles.getStyleIcon(
                            HairStyles.apiStyles[index],
                          ),
                          imagePath: HairStyles.getImagePath(index),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Renk Paleti
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Renk Seçimi (Opsiyonel)',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.surfacePrimary,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.mediumGray),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.pureBlack.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Kaydırılabilir renk paleti
                        SizedBox(
                          height: 200,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                // 1. Satır - 4 renk
                                Row(
                                  children: [
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[0],
                                        label: HairColors.colorLabels[0],
                                        imagePath: HairColors.colorImages[0],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[0],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[0]
                                              ? null
                                              : HairColors.colors[0],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[1],
                                        label: HairColors.colorLabels[1],
                                        imagePath: HairColors.colorImages[1],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[1],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[1]
                                              ? null
                                              : HairColors.colors[1],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[2],
                                        label: HairColors.colorLabels[2],
                                        imagePath: HairColors.colorImages[2],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[2],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[2]
                                              ? null
                                              : HairColors.colors[2],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[3],
                                        label: HairColors.colorLabels[3],
                                        imagePath: HairColors.colorImages[3],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[3],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[3]
                                              ? null
                                              : HairColors.colors[3],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                // 2. Satır - 4 renk
                                Row(
                                  children: [
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[4],
                                        label: HairColors.colorLabels[4],
                                        imagePath: HairColors.colorImages[4],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[4],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[4]
                                              ? null
                                              : HairColors.colors[4],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[5],
                                        label: HairColors.colorLabels[5],
                                        imagePath: HairColors.colorImages[5],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[5],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[5]
                                              ? null
                                              : HairColors.colors[5],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[6],
                                        label: HairColors.colorLabels[6],
                                        imagePath: HairColors.colorImages[6],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[6],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[6]
                                              ? null
                                              : HairColors.colors[6],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[7],
                                        label: HairColors.colorLabels[7],
                                        imagePath: HairColors.colorImages[7],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[7],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[7]
                                              ? null
                                              : HairColors.colors[7],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                // 3. Satır - 4 renk
                                Row(
                                  children: [
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[8],
                                        label: HairColors.colorLabels[8],
                                        imagePath: HairColors.colorImages[8],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[8],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[8]
                                              ? null
                                              : HairColors.colors[8],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[9],
                                        label: HairColors.colorLabels[9],
                                        imagePath: HairColors.colorImages[9],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[9],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[9]
                                              ? null
                                              : HairColors.colors[9],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: ColorPaletteItem(
                                        color: HairColors.colors[10],
                                        label: HairColors.colorLabels[10],
                                        imagePath: HairColors.colorImages[10],
                                        isSelected:
                                            selectedColor ==
                                            HairColors.colors[10],
                                        onTap: () => setState(
                                          () => selectedColor =
                                              selectedColor ==
                                                  HairColors.colors[10]
                                              ? null
                                              : HairColors.colors[10],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (selectedColor != null) ...[
                          const SizedBox(height: 16),
                          Center(
                            child: TextButton.icon(
                              onPressed: () =>
                                  setState(() => selectedColor = null),
                              icon: const Icon(Icons.clear, size: 16),
                              label: const Text('Renk Seçimini Temizle'),
                              style: TextButton.styleFrom(
                                foregroundColor: AppTheme.error,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Oluştur Butonu - EN ALTA
              if (imageFile != null) ...[
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      debugPrint('🔍 Seçilen stil: ${selectedStyle ?? "Yok"}');
                      debugPrint(
                        '🔍 Seçilen renk: ${selectedColor != null ? HairColors.getColorName(selectedColor!) : "Yok"}',
                      );
                      context.read<TryOnCubit>().run(
                        imagePath: imageFile!.path,
                        hairStyle:
                            selectedStyle ?? 'LongWavy', // Varsayılan stil
                        color: selectedColor != null
                            ? HairColors.getColorName(selectedColor!)
                            : null,
                      );
                    },
                    icon: const Icon(Icons.auto_fix_high),
                    label: const Text('Saç Stilini Oluştur'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Sonuçlar
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Oluşturulan Saç Stilleri',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 300, // Sabit yükseklik
                    child: BlocBuilder<TryOnCubit, TryOnState>(
                      builder: (context, state) {
                        if (state.loading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (state.error != null) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    color: AppTheme.error,
                                    size: 32,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Hata Oluştu',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(color: AppTheme.error),
                                  ),
                                  const SizedBox(height: 4),
                                  Flexible(
                                    child: Text(
                                      _getUserFriendlyErrorMessage(
                                        state.error!,
                                      ),
                                      textAlign: TextAlign.center,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Farklı fotoğraf/stil deneyin',
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                        if (state.images.isEmpty) {
                          return const Center(child: Text('Sonuç yok.'));
                        }
                        return GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount:
                                    MediaQuery.of(context).size.width > 600
                                    ? 3
                                    : 2, // Responsive grid
                                mainAxisSpacing: 8,
                                crossAxisSpacing: 8,
                              ),
                          itemCount: state.images.length,
                          itemBuilder: (_, i) => ImageCard(state.images[i]),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
