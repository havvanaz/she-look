SheLook – Saç Modeli & Renk Deneme Uygulaması
Proje Özeti
SheLook, kullanıcıların kendi fotoğrafları üzerinde farklı saç stillerini ve renklerini denemelerini sağlayan bir mobil uygulamadır. 
Amaç, gerçekçi önizleme sunarak kullanıcıya kuaföre gitmeden önce karar desteği vermektir.

Proje, Flutter ile geliştirilmiş olup, Clean Architecture prensipleriyle katmanlara ayrılmıştır. 
Bloc/Cubit kullanılarak durum yönetimi yapılmıştır.

Özellikler
- 📷 Fotoğraf Yükleme – Kullanıcı galerisinden fotoğraf seçebilir.
- 💇 Saç Stili Seçimi – Ön tanımlı saç stilleri (örn. bob, pixie, dalgalı) arasından seçim.
- 🎨 Saç Rengi Paleti – Renk seçme (kırmızı, sarı, kahverengi vb.).
- 🤖 AI Entegrasyonu (Opsiyonel) – API üzerinden görsel işleme (örn. AILabTools).
- 💾 Sonucu İndir & Paylaş – İşlenmiş görseli cihazına kaydetme.
- 🌓 Tema Desteği – Uygulama koyu/renkli tema desteğiyle geliyor.
- 🚀 Onboarding & Landing – Kullanıcıya girişte basit rehber ekranları.

🏛 Mimari
Proje Clean Architecture yaklaşımıyla katmanlara ayrılmıştır:

lib/
├─ core/                # Tema, sabitler, hata sınıfları, servisler, DI
├─ features/
│  ├─ data/             # DataSource ve Repository implementasyonları
│  ├─ domain/           # Entities, UseCases, Repository arayüzleri
│  └─ presentation/     # UI (Pages, Widgets) ve Cubit state yönetimi
└─ main.dart            # Uygulama giriş noktası

📲 Kullanılan Teknolojiler
- Flutter (Dart SDK)
- flutter_bloc – State management
- get_it – Dependency injection
- dio – API client
- image_picker – Fotoğraf yükleme
- permission_handler – Depolama izinleri
- path_provider – Dosya kaydetme 
Havva Naz Çalık


