import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_bloc.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_event.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_state.dart';
import 'package:notes/domain/entities/note.dart';

class NoteDetailScreen extends StatefulWidget {
  const NoteDetailScreen({super.key});

  @override
  State<NoteDetailScreen> createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends State<NoteDetailScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  void _save() {
    final NoteDetailBloc bloc = context.read<NoteDetailBloc>();
    final NoteDetailStates state = bloc.state;

    if (state is NoteDetailLoaded) {
      bloc.add(SaveNoteDetailEvent(Note(
        id: state.note.id,
        title: _titleController.text,
        body: _bodyController.text,
      )));
    } else {
      final String id = DateTime.now().millisecondsSinceEpoch.toString();
      bloc.add(CreateNoteDetailEvent(Note(
        id: id,
        title: _titleController.text,
        body: _bodyController.text,
      )));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NoteDetailBloc, NoteDetailStates>(
      listener: (context, state) {
        if (state is NoteDetailSaved) {
          context.go('/');
        }
        if (state is NoteDetailLoaded) {
          _titleController.text = state.note.title;
          _bodyController.text = state.note.body;
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.yellow,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/'),
          ),
          title: const Text('Note'),
          actions: [
            IconButton(
              icon: const Icon(Icons.check),
              onPressed: _save,
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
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
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
