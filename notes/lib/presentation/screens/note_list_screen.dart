import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notes/presentation/bloc/note_list/note_list_bloc.dart';
import 'package:notes/presentation/bloc/note_list/note_list_state.dart';
import 'package:notes/presentation/widgets/note_card.dart';

class NotesListScreen extends StatelessWidget {
  const NotesListScreen({super.key});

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
      body: BlocBuilder<NoteListBloc, NoteListState>(
        builder: (context, state) {
          if (state is NoteListLoaded) {
            return Padding(
              padding: const EdgeInsets.all(5.0),
              child: ListView.builder(
                itemCount: state.notes.length,
                itemExtent: 60.0,
                itemBuilder: (context, index) {
                  final note = state.notes[index];
                  return GestureDetector(
                    onTap: () => context.go('/note/${note.id}'),
                    child: NoteCard(title: note.title, preview: _preview(note.body)),
                  );
                },
              ),
            );
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/create'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
