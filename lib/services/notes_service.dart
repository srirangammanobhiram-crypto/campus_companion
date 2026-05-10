import 'package:flutter/material.dart';
import '../models/note_model.dart';

class NotesService extends ChangeNotifier {
  final List<NoteModel> _notes = [
    NoteModel(
      id: '1',
      title: 'DBMS - Normalization',
      content: '1NF, 2NF, 3NF and BCNF examples. Practice queries before mid-sem.',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    NoteModel(
      id: '2',
      title: 'OS - Process Scheduling',
      content: 'Round Robin, SJF, Priority. Compare turnaround & waiting time.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  List<NoteModel> get notes => List.unmodifiable(_notes);

  void addNote(String title, String content) {
    _notes.insert(
      0,
      NoteModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        content: content,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void deleteNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }
}
