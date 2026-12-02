# Praktikum 10: Fetch Data di Flutter

## Tujuan
- Menggunakan package `http` untuk melakukan HTTP GET request ke API publik (JSONPlaceholder).
- Membuat model kustom (Post dan Comment) untuk merepresentasikan data JSON.
- Menampilkan list data secara asinkron menggunakan `FutureBuilder`.
- Navigasi antar halaman (HomeScreen ke CommentScreen) saat item diklik.
- Menangani error dan loading state.

## Struktur Project
```
praktikum10/
├── lib/
│   ├── main.dart                 # Entry point, tema Material 3
│   ├── models/
│   │   ├── post.dart             # Model Post (userId, id, title, body)
│   │   └── comment.dart          # Model Comment (postId, id, name, email, body)
│   ├── services/
│   │   └── api_service.dart      # Fungsi fetchPosts() dan fetchComments(postId)
│   └── screens/
│       ├── home_screen.dart      # Tampilan list post dengan FutureBuilder
│       └── comment_screen.dart   # Tampilan list komentar untuk post tertentu
├── android/app/src/main/
│   └── AndroidManifest.xml       # Menambahkan <uses-permission android:name="android.permission.INTERNET"/>
└── pubspec.yaml                  # Dependensi: http ^1.6.0
```

## Cara Menjalankan
1. Buka terminal di folder project:
   ```bash
   cd C:\Sem5\Sistem Mobile\praktikum10
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Jalankan aplikasi:
   ```bash
   flutter run -d chrome
   ```
   (atau -d windows jika VS C++ toolchain tersedia)

## Fitur Utama
- **HomeScreen**: Menampilkan list semua post dari JSONPlaceholder. Setiap kartu post bisa diklik untuk melihat komentar.
- **CommentScreen**: Menampilkan list komentar untuk postingan yang dipilih, dengan style card dan padding.
- **Loading**: Menampilkan `CircularProgressIndicator` saat data sedang diambil.
- **Error Handling**: Menampilkan pesan error jika request gagal (404, 500, dsb).
- **Navigasi**: Menggunakan `Navigator.push` untuk berpindah halaman dengan AppBar yang memiliki tombol kembali.

## API Endpoint
- Semua post: `https://jsonplaceholder.typicode.com/posts`
- Komentar per post: `https://jsonplaceholder.typicode.com/posts/{postId}/comments`

## Catatan Implementasi
- Menggunakan `FutureBuilder` di HomeScreen untuk menangani loading dan error state.
- Model dibuat dengan constructor `fromJson` dan properti final.
- `http.get` dipakai dengan header `Accept: application/json`.
- `await` digunakan pada fungsi async untuk menunggu respon dari server.
- `Navigator.push` digunakan untuk navigasi halaman tanpa mengubah state HomeScreen secara langsung.
