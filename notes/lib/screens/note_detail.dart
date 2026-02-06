import 'package:flutter/material.dart';
import 'package:notes/note.dart';

class NoteDetailScreen extends StatefulWidget {
  final Note note;

  const NoteDetailScreen({super.key, required this.note});

  @override
  State<NoteDetailScreen> createState() => NoteDetailScreenState();
}

class NoteDetailScreenState extends State<NoteDetailScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note.title);
    _bodyController = TextEditingController(text: widget.note.body);
  }

  void _goBack() {
    final Note updated = Note(
      id: widget.note.id,
      title: _titleController.text,
      body: _bodyController.text,
    );
    Navigator.of(context).pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (!didPop) _goBack();
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Note')),
        body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Заголовок',
                hintText: 'Введите заголовок',
                border: const OutlineInputBorder(),
                filled: true,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _bodyController,
              decoration: InputDecoration(
                labelText: 'Текст заметки',
                hintText: 'Введите текст',
                alignLabelWithHint: true,
                border: const OutlineInputBorder(),
                filled: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}