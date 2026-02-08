import 'package:notes/note.dart';

class NoteRepository {
  List<Note> _notes = <Note> [
    Note(id: '1', title: 'It\'s unbelievable...', body: 'He grew by 5 1111111111111111111111111111111111111'),
    Note(id: '2', title: 'This is incredible...', body: 'He grew by 10 2222222222222222222222222222222222222'),
    Note(id: '3', title: 'This can\'t be...', body: 'He grew by 15 333333333333333333333333333333333333333333'),
  ];

  
  List<Note> getAll() {
    return List<Note>.from(_notes);
  }

  Note getById(String id) {
    return _notes.firstWhere((n) => n.id == id);
  }

  void create(Note note) {
    _notes.add(note);
  }

  void delete(String id) {
    _notes.removeWhere((n) => n.id == id);
  }

  void update(Note note) {
    final int i = _notes.indexWhere((n) => n.id == note.id);
    _notes[i] = note;
  }
}