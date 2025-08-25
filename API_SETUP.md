# She Look - API Kurulum Rehberi

## API Anahtarı Kurulumu

Bu proje, AILab API'sini kullanarak saç stili deneme özelliği sunar. API anahtarınızı güvenli bir şekilde kullanmak için aşağıdaki yöntemlerden birini seçebilirsiniz.

## Yöntem 1: --dart-define ile (Önerilen - Windows için)

Windows'ta uygulamayı çalıştırırken API anahtarını `--dart-define` flag'i ile geçirin:

```bash
flutter run --dart-define=AILAB_API_KEY=e2ZxtHpGayhY4SgVAjxADKid8XoFpsWKv950PDlBOJmMEEtofyqB2ZeTz3J49USd
```

**Not**: Windows PowerShell'de environment variable'lar bazen Flutter ile uyumlu olmayabilir. Bu yöntem en güvenilir olanıdır.

## Yöntem 2: pubspec.yaml ile (Geliştirme için)

⚠️ **NOT**: `dart-define` konfigürasyonu `pubspec.yaml`'da çalışmaz. Bu yöntem desteklenmemektedir.

Bunun yerine Yöntem 1'i kullanın veya aşağıdaki alternatif yöntemleri deneyin:

### Alternatif 2.1: Windows Environment Variable
Windows'ta sistem environment variable olarak tanımlayın:
1. Sistem Özellikleri > Gelişmiş > Environment Variables
2. Yeni ekleyin: `AILAB_API_KEY` = `e2ZxtHpGayhY4SgVAjxADKid8XoFpsWKv950PDlBOJmMEEtofyqB2ZeTz3J49USd`

### Alternatif 2.2: PowerShell Session Variable
PowerShell'de session boyunca:
```powershell
$env:AILAB_API_KEY="e2ZxtHpGayhY4SgVAjxADKid8XoFpsWKv950PDlBOJmMEEtofyqB2ZeTz3J49USd
flutter run
```

## API Anahtarı Doğrulama

Uygulama çalıştığında, ana sayfada API anahtarının yüklenip yüklenmediğini gösteren bir durum kartı görünecektir:

- ✅ **Yüklendi**: API anahtarı başarıyla yüklendi
- ❌ **Yüklenmedi**: API anahtarı yüklenemedi

## Güvenlik Notları

⚠️ **ÖNEMLİ**: API anahtarınızı asla public repository'lerde paylaşmayın.

- `.env` dosyalarını `.gitignore`'a ekleyin
- Production ortamında environment variable kullanın
- API anahtarınızı güvenli tutun

## Test Etme

1. Uygulamayı çalıştırın
2. Ana sayfada API durum kartını kontrol edin
3. Bir fotoğraf seçin ve saç stili deneyin
4. API çağrılarının başarılı olduğunu doğrulayın

## Sorun Giderme

### API Anahtarı Yüklenmiyor

1. `flutter clean` çalıştırın
2. `flutter pub get` çalıştırın
3. **Windows için**: `--dart-define` flag'ini kullanarak çalıştırın:
   ```bash
   flutter run --dart-define=AILAB_API_KEY=e2ZxtHpGayhY4SgVAjxADKid8XoFpsWKv950PDlBOJmMEEtofyqB2ZeTz3J49USd
   ```
4. **PowerShell Environment Variable**: Session boyunca:
   ```powershell
   $env:AILAB_API_KEY="e2ZxtHpGayhY4SgVAjxADKid8XoFpsWKv950PDlBOJmMEEtofyqB2ZeTz3J49USd
   flutter run
   ```
5. Console'da debug mesajlarını kontrol edin (🔑 API Key loaded: YES/NO)

### HTTP 422 Hatası (Client Error)

Bu hata genellikle API'ye gönderilen parametrelerde problem olduğunu gösterir:

1. **Fotoğraf Formatı**: Sadece JPG/PNG formatında fotoğraf kullanın
2. **Fotoğraf Boyutu**: Çok büyük fotoğraflar (5MB+ üzeri) sorun yaratabilir
3. **Saç Stili**: Desteklenen stiller:
   - `ShortNeatBob`
   - `PixieCut`
   - `LongWavy`
   - `BobCut`
   - `CurlyBob`
   - `LongStraight`
   - `Ponytail`
4. **Renk Değerleri**: İngilizce renk isimleri kullanın (brown, black, blonde, red, vb.)
5. **Debug Log'ları**: Console'da API request detaylarını kontrol edin

### Genel API Sorunları

- API anahtarının geçerli olduğundan emin olun
- İnternet bağlantınızı kontrol edin
- AILab API servis durumunu kontrol edin
- Farklı fotoğraflar deneyin

## Destek

Herhangi bir sorun yaşarsanız, lütfen proje maintainer'ı ile iletişime geçin.
