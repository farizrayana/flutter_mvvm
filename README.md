# flutter_mvvm

Praktikum Mobile Programming P7 - Flutter dengan arsitektur MVVM.

## Menjalankan
1. `cp .env.example .env` (lalu isi `API_SERVER_URL` jika perlu)
2. `flutter pub get`
3. `flutter run`

## Struktur
- `lib/data/services` - memanggil API
- `lib/data/repositories` - mengolah data dari service
- `lib/domain/models` - model data
- `lib/ui/viewmodels` - state dan logika UI
- `lib/ui/views` - tampilan (widget)
