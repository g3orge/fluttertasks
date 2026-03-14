import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notes/domain/entities/note.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_bloc.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_event.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_state.dart';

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
        imagePath: state.note.imagePath,
      )));
    } else {
      final String id = DateTime.now().millisecondsSinceEpoch.toString();
      final imagePath = state is NoteDetailInitial ? state.imagePath : null;
      bloc.add(CreateNoteDetailEvent(Note(
        id: id,
        title: _titleController.text,
        body: _bodyController.text,
        imagePath: imagePath,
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
              icon: const Icon(Icons.share),
              onPressed: () {
                final bloc = context.read<NoteDetailBloc>();
                final state = bloc.state;
                if (state is NoteDetailLoaded) {
                  bloc.add(ShareNoteRequested());
                } else {
                  bloc.add(ShareNoteRequested(
                    draftText: '${_titleController.text}\n${_bodyController.text}',
                  ));
                }
              },
            ),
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
              BlocBuilder<NoteDetailBloc, NoteDetailStates>(
                buildWhen: (prev, curr) =>
                    curr is NoteDetailLoaded || curr is NoteDetailInitial,
                builder: (context, state) {
                  String? imagePath;
                  if (state is NoteDetailLoaded && state.note.imagePath != null) {
                    imagePath = state.note.imagePath;
                  } else if (state is NoteDetailInitial && state.imagePath != null) {
                    imagePath = state.imagePath;
                  }
                  if (imagePath != null && File(imagePath).existsSync()) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          File(imagePath),
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
              Row(
                children: [
                  TextButton.icon(
                    onPressed: () => context.read<NoteDetailBloc>().add(AttachImageFromCameraRequested()),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Камера'),
                  ),
                  TextButton.icon(
                    onPressed: () => context.read<NoteDetailBloc>().add(AttachImageFromGalleryRequested()),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Галерея'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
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
