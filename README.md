# Bolasoft Muda Mini

Aplikasi manajemen sederhana untuk siswa sekolah sepak bola. Aplikasi ini dibuat untuk memenuhi tantangan dengan fitur dasar seperti login mock, manajemen state, tampilan jadwal, profil siswa, dan notifikasi pengingat jadwal lokal.

## Tools yang Digunakan
* **Framework:** Flutter (Dart)
* **State Management:** Provider 
* **Notifikasi Lokal:** `flutter_local_notifications`
* **IDE/Editor:** Visual Studio Code 

## Bagian yang Dibantu AI (Gemini)
Dalam pengerjaan proyek ini, saya memanfaatkan AI untuk:
1. **Brainstorming Arsitektur:** Menentukan pendekatan *Mock Data* dan pemilihan *State Management* (Provider) agar aliran data lebih rapi.
2. **Boilerplate Code:** Membantu men-generate kerangka kode dasar untuk Model (Siswa, Jadwal), Provider, dan antarmuka pengguna (UI) dasar seperti halaman Login, Home, Detail, dan Profil.
3. **Troubleshooting Error:** Membantu menganalisis dan memberikan solusi terkait *error* pada konfigurasi *native* Android (Gradle) dan pembaruan sintaks *package*.

## Kendala yang Dihadapi & Cara Mengatasinya
1. **Kendala:** *Error "core library desugaring"* saat memasang `flutter_local_notifications`.
   * **Cara Mengatasi:** Mengubah konfigurasi pada `android/app/build.gradle.kts` dengan mengaktifkan `isCoreLibraryDesugaringEnabled = true` dan menambahkan dependensi `desugar_jdk_libs` versi 2.1.4.
2. **Kendala:** *Error* sintaks parameter pada *package* notifikasi versi 20.
   * **Cara Mengatasi:** Menyesuaikan kode pemanggilan fungsi `.initialize()` dan `.show()` dari *positional parameter* menjadi *named parameter* (seperti `settings:`, `id:`, `title:`).