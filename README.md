# 🐅 FaunaDex Indonesia

Pokédex hewan Nusantara berbasis Flutter. Jelajahi satwa Indonesia, simpan yang kamu suka, dan kenali status konservasinya.

> Project ini dibuat sebagai latihan Flutter dengan state management **Provider** dan penyimpanan lokal **shared_preferences**. Data hewan dibaca dari file JSON di `assets`, jadi tidak membutuhkan backend.

---

## 📑 Daftar Isi

1. [Fitur](#-fitur)
2. [Teknologi](#-teknologi)
3. [Struktur Project](#-struktur-project)
4. [Alur Data](#-alur-data)
5. [Format Data Hewan](#-format-data-hewan)
6. [Panduan Pembuatan](#-panduan-pembuatan)
7. [Menjalankan Aplikasi](#-menjalankan-aplikasi)
8. [Checklist Pengujian](#-checklist-pengujian)
9. [Pengembangan Lanjutan](#-pengembangan-lanjutan)
10. [Troubleshooting](#-troubleshooting)
11. [Atribusi dan Lisensi](#-atribusi-dan-lisensi)

---

## ✨ Fitur

| Fitur | Keterangan |
|---|---|
| **Pokédex** | Grid hewan dengan pencarian (nama umum dan nama ilmiah) dan filter kategori |
| **Detail Hewan** | Foto, nama ilmiah, habitat, asal daerah, status konservasi, deskripsi, dan fakta unik |
| **Favorit** | Tombol hati di kartu dan halaman detail, tersimpan permanen di perangkat |
| **Profil Pengguna** | Nama, bio, statistik jumlah favorit, dan edit profil |
| **Mode Gelap** | Toggle terang/gelap yang tersimpan antar sesi |

---

## 🛠 Teknologi

| Komponen | Pilihan |
|---|---|
| Framework | Flutter (3.x) dengan Material 3 |
| Bahasa | Dart |
| State management | [`provider`](https://pub.dev/packages/provider) |
| Penyimpanan lokal | [`shared_preferences`](https://pub.dev/packages/shared_preferences) |
| Sumber data | File JSON lokal di `assets/data/` |

---

## 📁 Struktur Project

```
lib/
├── main.dart                      # entry point, MultiProvider, MaterialApp
│
├── models/
│   └── animal.dart                # class Animal + fromJson
│
├── providers/
│   ├── animal_provider.dart       # load JSON, search, filter kategori
│   ├── favorite_provider.dart     # toggle & simpan favorit
│   ├── profile_provider.dart      # nama & bio pengguna
│   └── theme_provider.dart        # mode terang/gelap
│
├── screens/
│   ├── main_screen.dart           # bottom navigation (3 tab)
│   ├── home_screen.dart           # grid Pokédex + search + filter
│   ├── detail_screen.dart         # detail hewan
│   ├── favorite_screen.dart       # daftar hewan favorit
│   ├── profile_screen.dart        # profil + statistik + toggle tema
│   └── edit_profile_screen.dart   # form edit nama & bio
│
├── widgets/
│   ├── animal_card.dart           # kartu hewan di grid
│   ├── favorite_button.dart       # tombol hati (dipakai di card & detail)
│   ├── search_field.dart          # kolom pencarian
│   ├── category_filter.dart       # chip kategori horizontal
│   ├── conservation_badge.dart    # badge status konservasi berwarna
│   ├── info_tile.dart             # baris info (ikon + label + nilai)
│   ├── empty_state.dart           # tampilan kosong
│   ├── profile_header.dart        # avatar + nama + bio
│   └── stat_card.dart             # kartu angka statistik
│
└── utils/
    └── constants.dart             # konstanta (mis. grid delegate)

assets/
├── data/animals.json              # data hewan
└── images/                        # foto hewan (nama file = id hewan)
```

### Tanggung jawab tiap lapisan

| Lapisan | Tugas | Boleh tahu tentang |
|---|---|---|
| `models` | Bentuk data | Tidak ada |
| `providers` | Menyimpan state dan logika | `models`, storage |
| `screens` | Menyusun satu halaman penuh | `providers`, `widgets`, `models` |
| `widgets` | Potongan UI yang bisa dipakai ulang | `providers` (seperlunya), `models` |
| `utils` | Konstanta dan helper | Tidak ada |

---

## 🔄 Alur Data

```
animals.json ──► AnimalProvider ──► HomeScreen
                       │
                       └──────────► FavoriteScreen ◄── FavoriteProvider (hanya menyimpan id)
```

- `AnimalProvider` memuat seluruh data hewan dari JSON.
- `FavoriteProvider` **hanya menyimpan id** hewan favorit ke `shared_preferences`.
- `FavoriteScreen` mendapatkan daftar favorit dengan mencocokkan id tersebut ke data di `AnimalProvider`. Dengan begitu data hewan tidak tersimpan dobel.

---

## 🗂 Format Data Hewan

Satu objek hewan di `assets/data/animals.json`:

```json
{
  "id": "komodo",
  "name": "Komodo",
  "scientificName": "Varanus komodoensis",
  "category": "Reptil",
  "habitat": "Savana dan hutan kering",
  "origin": "Nusa Tenggara Timur",
  "conservationStatus": "Terancam Punah",
  "description": "Kadal terbesar di dunia yang hanya hidup di beberapa pulau di NTT.",
  "funFact": "Dapat tumbuh hingga sekitar 3 meter dan memiliki penciuman yang sangat tajam.",
  "image": "assets/images/komodo.jpg"
}
```

| Field | Tipe | Catatan |
|---|---|---|
| `id` | string | Unik, huruf kecil dan underscore. Dipakai sebagai kunci favorit dan nama file foto |
| `name` | string | Nama umum |
| `scientificName` | string | Nama ilmiah |
| `category` | string | Mis. `Mamalia`, `Burung`, `Reptil`, `Amfibi`, `Ikan` |
| `habitat` | string | Lingkungan hidup |
| `origin` | string | Daerah asal atau persebaran |
| `conservationStatus` | string | Gunakan nilai yang dikenali `ConservationBadge`: `Kritis`, `Terancam Punah`, `Rentan`, `Hampir Terancam`, atau status lain (ditampilkan hijau) |
| `description` | string | Deskripsi singkat |
| `funFact` | string | Fakta unik |
| `image` | string | Path asset foto |

> ⚠️ **Jangan mengubah `id` setelah dipakai.** Favorit yang sudah tersimpan di perangkat mengacu ke id tersebut.

---

## 🚀 Panduan Pembuatan

Ikuti urutan ini agar error import tidak menumpuk. Lapisan bawah (model dan provider) dibuat lebih dulu, baru UI.

### Step 1: Buat project dan install package

```bash
flutter create fauna_dex
cd fauna_dex
flutter pub add provider shared_preferences
```

Daftarkan assets di `pubspec.yaml`:

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/data/
    - assets/images/
```

Buat folder `assets/data` dan `assets/images`. Folder harus ada dan sebaiknya berisi minimal satu file, kalau tidak build bisa error.

### Step 2: Siapkan data

1. Buat `assets/data/animals.json` dengan format di atas. Targetkan 15 sampai 20 hewan.
2. Taruh foto di `assets/images/` dengan nama file sesuai `id` (mis. `komodo.jpg`).
3. Cek status konservasi tiap hewan di [IUCN Red List](https://www.iucnredlist.org/) karena statusnya bisa berubah.

Contoh hewan yang cocok: Komodo, Harimau Sumatera, Orangutan Kalimantan, Badak Jawa, Cenderawasih, Anoa, Elang Jawa, Gajah Sumatera, Maleo, Tarsius.

### Step 3: Buat model

File: `lib/models/animal.dart`

Buat class `Animal` dengan 10 field sesuai tabel format data (semua `final`, constructor `const` dengan `required`), lalu tambahkan `factory Animal.fromJson(Map<String, dynamic> json)` yang memetakan tiap key JSON ke field.

### Step 4: Buat provider

| File | Isi | Penyimpanan |
|---|---|---|
| `animal_provider.dart` | `loadAnimals()` membaca JSON lewat `rootBundle`; getter `filtered` menggabungkan pencarian dan kategori; `categories` dibangun otomatis dari data | Tidak ada |
| `favorite_provider.dart` | `Set<String>` berisi id; `toggle(id)`; `isFavorite(id)`; `count` | key `favorite_ids` |
| `profile_provider.dart` | `name`, `bio`, `update(...)` | key `profile_name`, `profile_bio` |
| `theme_provider.dart` | `isDark`, `setDark(bool)` | key `is_dark` |

Pola yang sama di ketiga provider berbasis storage:

1. `load()` dipanggil sekali saat app dibuka, membaca dari `SharedPreferences`.
2. Setiap perubahan memanggil `notifyListeners()` **dulu** supaya UI langsung responsif, baru menulis ke storage.

### Step 5: Buat `main.dart`

Daftarkan semua provider dengan `MultiProvider`, dan langsung panggil `load` saat dibuat:

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AnimalProvider()..loadAnimals()),
    ChangeNotifierProvider(create: (_) => FavoriteProvider()..load()),
    ChangeNotifierProvider(create: (_) => ProfileProvider()..load()),
    ChangeNotifierProvider(create: (_) => ThemeProvider()..load()),
  ],
  child: const FaunaDexApp(),
)
```

Di `FaunaDexApp`, baca `ThemeProvider` dengan `context.watch` lalu atur `themeMode`. Pakai `ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true)` untuk tema terang, dan tambahkan `brightness: Brightness.dark` untuk tema gelap. `home` mengarah ke `MainScreen`.

> Di tahap ini `main.dart` akan merah karena `MainScreen` belum ada. Itu normal, selesai setelah Step 7.

### Step 6: Buat widget

Kerjakan dari yang paling kecil:

| Urutan | File | Catatan penting |
|---|---|---|
| 1 | `utils/constants.dart` | `SliverGridDelegateWithFixedCrossAxisCount` 2 kolom, `childAspectRatio: 0.8` |
| 2 | `favorite_button.dart` | Pakai `context.select` agar hanya rebuild saat status hewan itu berubah; aksi lewat `context.read` |
| 3 | `conservation_badge.dart` | `switch` status ke warna; `Chip` dengan ikon perisai |
| 4 | `info_tile.dart` | `ListTile` dengan `contentPadding: EdgeInsets.zero`; parameter `icon`, `label`, `value` |
| 5 | `empty_state.dart` | `Center` + `Column` (ikon besar dan teks); parameter `icon`, `message` |
| 6 | `search_field.dart` | `TextField` dengan `onChanged` ke `AnimalProvider.setQuery` |
| 7 | `category_filter.dart` | `ListView` horizontal berisi `ChoiceChip` |
| 8 | `animal_card.dart` | `Card` + `InkWell` yang membuka `DetailScreen`; foto dengan `errorBuilder`; `FavoriteButton` di pojok kanan atas |
| 9 | `profile_header.dart`, `stat_card.dart` | Avatar berisi inisial nama; kartu angka |

**Tips:** pada setiap file, tambahkan import yang dibutuhkan (`package:flutter/material.dart`, `package:provider/provider.dart`, model, dan widget lain). Di VS Code atau Android Studio, tekan `Ctrl + .` pada kode yang merah untuk auto-import.

### Step 7: Buat screen

| File | Isi |
|---|---|
| `main_screen.dart` | `Scaffold` dengan `IndexedStack` dan `NavigationBar` 3 tab: Pokédex, Favorit, Profil. `IndexedStack` menjaga posisi scroll tiap tab |
| `home_screen.dart` | `AppBar`, lalu `Column` berisi `SearchField`, `CategoryFilter`, dan `GridView.builder`. Tampilkan loading saat data dimuat dan `EmptyState` bila hasil kosong |
| `detail_screen.dart` | `CustomScrollView` dengan `SliverAppBar` (foto, `FavoriteButton`) lalu `SliverToBoxAdapter` berisi nama ilmiah, badge, `InfoTile`, deskripsi, dan kartu fakta unik |
| `favorite_screen.dart` | Filter `animals` dengan id dari `FavoriteProvider`; tampilkan grid atau `EmptyState` |
| `profile_screen.dart` | `ProfileHeader`, dua `StatCard` (Favorit, Total Hewan), `SwitchListTile` mode gelap, dan `ListTile` ke Edit Profil |
| `edit_profile_screen.dart` | `StatefulWidget` dengan dua `TextEditingController` (nilai awal dari `ProfileProvider` di `initState`), `Form` dengan validasi nama wajib diisi, tombol Simpan yang memanggil `update(...)` lalu `Navigator.pop`, dan `dispose()` untuk controller |

---

## ▶️ Menjalankan Aplikasi

```bash
flutter pub get
flutter run
```

Pilih perangkat (emulator, HP fisik, atau Chrome) saat diminta.

---

## ✅ Checklist Pengujian

- [ ] Grid muncul, pencarian dan filter kategori bekerja
- [ ] Tap kartu membuka halaman detail
- [ ] Tombol hati bisa ditekan di grid maupun detail
- [ ] Tab Favorit langsung ikut berubah
- [ ] **Tutup aplikasi sepenuhnya lalu buka lagi**: favorit, nama profil, dan mode gelap tetap tersimpan
- [ ] Edit profil tersimpan dan tampil di tab Profil
- [ ] Foto yang hilang menampilkan ikon cadangan, bukan crash
- [ ] Tampilan nyaman di mode terang maupun gelap

---

## 🌱 Pengembangan Lanjutan

- [ ] Animasi `Hero` antara kartu dan detail. Tag harus unik per layar, kalau tag yang sama dipakai di tab Pokédex dan Favorit akan muncul error
- [ ] Filter berdasarkan status konservasi dan urutkan A–Z
- [ ] Halaman kuis "Tebak Hewan" memakai data yang sama
- [ ] Peta persebaran hewan memakai package peta
- [ ] Foto profil dari galeri
- [ ] Pindah data ke API atau Firebase kalau data sudah banyak
- [ ] Unit test untuk `FavoriteProvider` dan `AnimalProvider`

---

## 🧯 Troubleshooting

| Masalah | Penyebab umum | Solusi |
|---|---|---|
| `Unable to load asset` | Path salah atau assets belum didaftarkan | Cek indentasi `pubspec.yaml`, pastikan nama file sama persis (huruf besar/kecil), lalu `flutter pub get` dan restart app penuh |
| Build error soal folder assets | Folder `assets/images` kosong atau tidak ada | Pastikan folder ada dan berisi minimal satu file |
| Merah di `Provider`, `context.watch`, dsb. | Import belum ditambahkan | Tambah `import 'package:provider/provider.dart';` |
| Data favorit tidak muncul setelah restart | `load()` belum dipanggil | Pastikan ada `..load()` di `MultiProvider` |
| Perubahan JSON tidak terbaca | Asset di-cache saat hot reload | Lakukan hot restart atau jalankan ulang app |
| Error Hero tag duplikat | Tag sama muncul di dua tab yang hidup bersamaan (`IndexedStack`) | Buat tag unik, mis. tambahkan prefix nama tab |

---

## 📸 Atribusi dan Lisensi

- Gunakan foto berlisensi bebas (misalnya [Wikimedia Commons](https://commons.wikimedia.org/) atau [Unsplash](https://unsplash.com/)) dan cantumkan atribusi sesuai ketentuan lisensinya.
- Data status konservasi bersumber dari IUCN Red List. Verifikasi ulang sebelum dipublikasikan.
- Tambahkan file `LICENSE` sesuai kebutuhan project kamu (mis. MIT).