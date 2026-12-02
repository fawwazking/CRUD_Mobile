import 'package:flutter/material.dart';

import '../models/album.dart';
import '../services/api_service.dart';

class SendDataScreen extends StatefulWidget {
  const SendDataScreen({super.key});

  @override
  State<SendDataScreen> createState() => _SendDataScreenState();
}

class _SendDataScreenState extends State<SendDataScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _idController = TextEditingController(text: '1');
  Future<Album>? _futureAlbum;
  int? _lastResultId;

  @override
  void initState() {
    super.initState();
    _lastResultId = 1;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _idController.dispose();
    super.dispose();
  }

  int? _parseId() {
    final parsed = int.tryParse(_idController.text.trim());
    if (parsed == null) {
      _showSnack('ID tidak valid.');
      return null;
    }
    return parsed;
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _create() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      _showSnack('Judul tidak boleh kosong.');
      return;
    }
    setState(() => _futureAlbum = createAlbum(title));
  }

  Future<void> _update() async {
    final id = _parseId();
    final title = _titleController.text.trim();
    if (id == null || title.isEmpty) return;
    setState(() => _futureAlbum = updateAlbum(id, title));
  }

  Future<void> _delete() async {
    final id = _parseId();
    if (id == null) return;
    try {
      await deleteAlbum(id);
      _showSnack('Album $id berhasil dihapus.');
      setState(() => _futureAlbum = null);
    } catch (e) {
      _showSnack(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Send Data: Create, Update & Delete')),
      body: FutureBuilder<Album?>(
        future: _futureAlbum,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, color: Colors.red, size: 48),
                    const SizedBox(height: 16),
                    Text(
                      'Error: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }
          if (snapshot.hasData && snapshot.data != null) {
            final album = snapshot.data!;
            setState(() => _lastResultId = album.id);
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 48,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Success!',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text('ID: ${album.id}'),
                    const SizedBox(height: 8),
                    Text('Title: ${album.title}'),
                  ],
                ),
              ),
            );
          }
          return _buildForm(context);
        },
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          TextField(
            controller: _idController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Album ID (untuk Update/Delete)',
              hintText: '1',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Album Title',
              hintText: 'Enter Title',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Create Data'),
            onPressed: _create,
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            icon: const Icon(Icons.edit),
            label: const Text('Update Data'),
            onPressed: _update,
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            icon: const Icon(Icons.delete),
            label: const Text('Delete Data'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: _delete,
          ),
        ],
      ),
    );
  }
}
