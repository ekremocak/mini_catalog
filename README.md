# Mini Katalog Uygulaması

Flutter ile geliştirilmiş basit bir ürün katalog uygulaması. Bu proje, Flutter eğitimi kapsamında hazırlanmıştır.

## Ekran Görüntüleri

| Ana Sayfa | Ürün Listesi | Ürün Detayı |
|-----------|-------------|-------------|
| ![Ana Sayfa](screenshots/home.png) | ![Ürün Listesi](screenshots/product_list.png) | ![Ürün Detayı](screenshots/product_detail.png) |

## Özellikler

- Ana sayfa (banner + kategoriler)
- Ürün listesi ekranı (GridView)
- Ürün arama ve filtreleme
- Ürün detay sayfası
- Sepete ekleme (state simülasyonu)
- Navigator ile sayfa geçişleri
- Route Arguments ile veri taşıma
- FakeStore API entegrasyonu (internet yoksa mock data)

## Kullanılan Flutter Sürümü

Flutter 3.x (Dart SDK >=3.0.0)

## Kullanılan Paketler

- `flutter/material.dart` (temel UI)
- `http: ^1.2.0` (API isteği)

## Proje Yapısı

```
lib/
├── main.dart
├── models/
│   ├── product.dart
│   └── cart.dart
├── screens/
│   ├── home_screen.dart
│   ├── product_list_screen.dart
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
└── widgets/
    └── product_card.dart
```

## Çalıştırma Adımları

1. Repoyu klonlayın:
   ```bash
   git clone https://github.com/KULLANICI_ADINIZ/mini_catalog.git
   cd mini_catalog
   ```

2. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```

3. Emülatör veya fiziksel cihazı bağlayın, ardından çalıştırın:
   ```bash
   flutter run
   ```

## Veri Kaynağı

Ürün verileri [FakeStore API](https://fakestoreapi.com/products) üzerinden çekilmektedir.  
İnternet bağlantısı olmadığında uygulama dahili mock data ile çalışır.
