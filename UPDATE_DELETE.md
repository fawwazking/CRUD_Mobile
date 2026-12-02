# Update Delete - Praktikum 10

## Tambahkan Update dan Delete ke Aplikasi

### Struktur Baru
```
praktikum10/
├── lib/
│   ├── models/
│   │   ├── album.dart          # Model untuk Album (ID, Title)
│   │   ├── post.dart           # Model untuk Post (userId, ID, title, body)
│   │   └── comment.dart        # Model untuk Comment (postId, ID, name, email, body)
│   ├── services/
│   │   └── api_service.dart    # createAlbum(), updateAlbum(), deleteAlbum()
│   ├── screens/
│   │   ├── home_screen.dart    # List post + navigate ke send_data.dart
│   │   ├── comment_screen.dart # List komentar untuk post tertentu
│   │   └── send_data.dart      # Create, Update, Delete Album (BARU)
│   └── main.dart               # Entry point
```

### Fitur SendDataScreen

#### Input
1. **Album ID** - Untuk Update dan Delete (default: 1)
2. **Album Title** - Conten judul album untuk Create/Update

#### Tombol
1. **Create Data** - POST ke `https://jsonplaceholder.typicode.com/albums`
2. **Update Data** - PUT ke `https://jsonplaceholder.typicode.com/albums/{id}`
3. **Delete Data** - DELETE ke `https://jsonplaceholder.typicode.com/albums/{id}`

#### State
- Loading indicator saat request masih berjalan
- Success message dengan ID dan Title setelah berhasil
- Error message jika gagal (tidak valid ID, server error, dsb)

### Cara Akses
1. Buka aplikasi di Chrome
2. Klik ikon "kirim/pesan" (send icon) di AppBar
3. Navigasi ke "Send Data" screen

### Integrasi

**home_screen.dart:**
```dart
import 'send_data.dart';

// Di AppBar:
IconButton(
  icon: const Icon(Icons.send),
  tooltip: 'Send Data (Create/Update/Delete)',
  onPressed: () => Navigator.push(...SendDataScreen()),
)
```

**api_service.dart:**
```dart
// Create Album (POST)
Future<Album> createAlbum(String title)

// Update Album (PUT)
Future<Album> updateAlbum(int id, String title)

// Delete Album (DELETE)
Future<void> deleteAlbum(int id)
```

### Catatan
- Gunakan **JSON Placeholder** sebagai API publik (data bersifat dummy).
- Update/Delete tidak permanent (data dihapus tidak bisa dipulihkan).
- Validasi input: Title tidak boleh kosong, ID harus angka valid.
