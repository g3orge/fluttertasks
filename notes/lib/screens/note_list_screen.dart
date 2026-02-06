import 'package:flutter/material.dart';
import 'package:notes/note.dart';
import 'package:notes/screens/note_card.dart';
import 'package:notes/screens/note_detail.dart';

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key});

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  final List<Note> _notes = <Note>[
    Note(id: '1', title: 'It\'s unbelievable...', body: 'He grew by 5 1111111111111111111111111111111111111'),
    Note(id: '2', title: 'This is incredible...', body: 'He grew by 10 2222222222222222222222222222222222222'),
    Note(id: '3', title: 'This can\'t be...', body: 'He grew by 15 333333333333333333333333333333333333333333'),
  ];

  String _preview(String body) {
    if (body.length <= 30) return body;
    return '${body.substring(0, 30)}...';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: Text('Notes'),
      ),
      body: ListView.builder(
        itemCount: _notes.length,
        itemExtent: 60.0,
        itemBuilder: (context, index) {
          final Note note = _notes[index];
          return GestureDetector(
            onTap: () async {
              final Note? value = await Navigator.of(context).push<Note>(
                MaterialPageRoute<Note>(
                  builder: (context) => NoteDetailScreen(note: note),
                ),
              );
              if (value != null) {
                final int i = _notes.indexWhere((Note n) => n.id == value.id);
                if (i >= 0) {
                  setState(() {
                    _notes[i] = value;
                  });
                }
              }
            },
            child: NoteCard(title: note.title, preview: _preview(note.body)),
          );
        },
      ),
    );
  }
}