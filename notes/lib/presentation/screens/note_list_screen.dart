import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notes/presentation/bloc/auth/auth_bloc.dart';
import 'package:notes/presentation/bloc/auth/auth_event.dart';
import 'package:notes/presentation/bloc/note_list/note_list_bloc.dart';
import 'package:notes/presentation/bloc/note_list/note_list_event.dart';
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
        leading: IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () => context.read<AuthBloc>().add(AuthLoggedOut()),
        ),
        title: const Text('Notes'),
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
                  return Dismissible(
                    key: ValueKey(note.id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 16),
                      child: const Icon(Icons.delete, color: Colors.white, size: 28),
                    ),
                    confirmDismiss: (direction) async {
                      return await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Удалить заметку?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx, false),
                              child: const Text('Отмена'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(ctx, true),
                              child: const Text('Удалить', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    },
                    onDismissed: (direction) {
                      context.read<NoteListBloc>().add(DeleteNoteListEvent(note.id));
                    },
                    child: GestureDetector(
                      onTap: () => context.go('/note/${note.id}'),
                      child: NoteCard(title: note.title, preview: _preview(note.body)),
                    ),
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
