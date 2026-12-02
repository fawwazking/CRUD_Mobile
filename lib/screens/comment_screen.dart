import 'package:flutter/material.dart';

import '../models/comment.dart';
import '../services/api_service.dart';

class CommentScreen extends StatelessWidget {
  final int postId;
  final String postTitle;

  const CommentScreen({super.key, required this.postId, required this.postTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Komentar: $postTitle'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FutureBuilder<List<Comment>>(
        future: fetchComments(postId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Gagal memuat komentar: ${snapshot.error}'));
          } else {
            final comments = snapshot.data!;
            if (comments.isEmpty) {
              return const Center(child: Text('Belum ada komentar'));
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: comments.length,
              itemBuilder: (context, index) {
                final comment = comments[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          comment.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          comment.email,
                          style: const TextStyle(
                            fontStyle: FontStyle.italic,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(comment.body),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
