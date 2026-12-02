import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/album.dart';
import '../models/comment.dart';
import '../models/post.dart';

// Fetch semua post dari JSON Placeholder
Future<List<Post>> fetchPosts() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    headers: {'Accept': 'application/json'},
  );
  if (response.statusCode != 200) {
    throw Exception('Gagal memuat post: HTTP ${response.statusCode}');
  }
  return List<Post>.from(
    jsonDecode(response.body).map((item) => Post.fromJson(item)),
  );
}

// Fetch komentar berdasarkan id postingan (dinamis via parameter)
Future<List<Comment>> fetchComments(int postId) async {
  final response = await http.get(
    Uri.parse(
      'https://jsonplaceholder.typicode.com/posts/$postId/comments',
    ),
    headers: {'Accept': 'application/json'},
  );
  if (response.statusCode != 200) {
    throw Exception('Gagal memuat komentar: HTTP ${response.statusCode}');
  }
  return List<Comment>.from(
    jsonDecode(response.body).map((item) => Comment.fromJson(item)),
  );
}

// Create Album baru
Future<Album> createAlbum(String title) async {
  final response = await http.post(
    Uri.parse('https://jsonplaceholder.typicode.com/albums'),
    headers: {'Content-Type': 'application/json; charset=UTF-8'},
    body: jsonEncode({'title': title}),
  );
  if (response.statusCode == 201) {
    return Album.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  } else {
    throw Exception('Gagal membuat album: HTTP ${response.statusCode}');
  }
}

// Update Album
Future<Album> updateAlbum(int id, String title) async {
  final response = await http.put(
    Uri.parse('https://jsonplaceholder.typicode.com/albums/$id'),
    headers: {'Content-Type': 'application/json; charset=UTF-8'},
    body: jsonEncode({'title': title}),
  );
  if (response.statusCode == 200) {
    return Album.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  } else {
    throw Exception('Gagal mengupdate album: HTTP ${response.statusCode}');
  }
}

// Delete Album
Future<void> deleteAlbum(int id) async {
  final response = await http.delete(
    Uri.parse('https://jsonplaceholder.typicode.com/albums/$id'),
  );
  if (response.statusCode != 200) {
    throw Exception('Gagal menghapus album: HTTP ${response.statusCode}');
  }
}
