# FaunaDex Indonesia

FaunaDex merupakan aplikasi mobile berbasis Flutter yang dirancang sebagai ensiklopedia satwa endemik Indonesia dengan konsep tampilan menyerupai Pokédex.

Melalui aplikasi ini, pengguna dapat menjelajahi berbagai informasi satwa, seperti nama, nama ilmiah, kategori, habitat, asal, status konservasi, deskripsi, dan fakta menarik.

Selain sebagai media informasi, aplikasi ini juga dilengkapi dengan fitur akun pengguna, favorit, catatan kesan, pencarian, filter kategori, serta pengaturan profil.

## Fitur

- Daftar akun dan login (akun disimpan lokal dengan SharedPreferences, kata sandi di-hash SHA-256)
- FaunaDex: grid satwa, Satwa Hari Ini, pencarian, filter kategori, urutan
- Detail satwa: deskripsi, habitat, asal, status konservasi, fun fact
- Favorit per akun dan catatan kesan untuk setiap satwa favorit
- Profil: statistik, edit profil, mode gelap, keluar

## Pembagian tugas
Dalam pengembangannya, proyek ini dikerjakan oleh empat anggota tim dengan pembagian tanggung jawab berdasarkan bagian aplikasi dan commit masing-masing.

| Anggota | Halaman |
| --- | --- |
| Charoline Rafista | Splash, Login, Daftar (`auth_gate`, `login_screen`, `signup_screen`) |
| Christian Dustin Efendy | Pokédex / Home dan data satwa (`home_screen`, `animals.json`) |
| Dewi | Detail dan Favorit (`detail_screen`, `favorite_screen`) |
| Steven Christian Lauw | Navigasi bawah, Profil, Edit Profil (`main_screen`, `profile_screen`, `edit_profile_screen`) |

## Package tambahan yang digunakan

- provider
- shared_preferences
- crypto

## Cara menjalankan aplikasi

1. `flutter pub get`
2. `flutter run`
