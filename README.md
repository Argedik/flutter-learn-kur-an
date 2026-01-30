# Elif-Ba Eğitim (UI Prototipi)

Bu proje yalnızca Flutter arayüz prototipidir. Mikrofon, ses işleme, yapay zekâ, backend ve HTTP entegrasyonu içermez.

## Klasör Yapısı

```
lib/
  app/         # tema, router, sabitler
  features/    # harfler, dersler, alıştırma, ilerleme ekranları
  shared/      # ortak widgetlar ve UI kit
  data/        # model sınıfları + dummy veriler
```

## Çalıştırma

```
flutter pub get
flutter run
```

## Gelecekte Mikrofon + Yapay Zekâ Ekleme (Kısa Notlar)

- Mikrofon: `record` ve `permission_handler` paketlerini ekleyip izin akışı oluşturun.
- Veri katmanı: `data/` altında bir `AudioRecorderService` ve `PracticeRepository` soyutlaması tanımlayın.
- AI değerlendirme: `PracticeRepository` üzerinden telaffuz skoru dönen bir servis ekleyin.
- UI: `PracticeScreen` içinde "Dinle" ve "Kaydet" butonlarını gerçek akışa bağlayın.
- Durum yönetimi: Alıştırma sonuçlarını kalıcı hale getirmek için lokal DB (örn. Hive/Isar) ekleyin.
