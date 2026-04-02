import 'package:day39/core/result.dart';
import 'package:day39/features/notes/domain/entities/note.dart';

/// Repository interface для работы с Notes
abstract class NoteRepository {
  /// Создает новую заметку
  Future<Result<Note>> addNote(Note note);

  /// Получает все заметки
  Future<Result<List<Note>>> getAllNotes();

  /// Получает заметку по ID
  Future<Result<Note>> getNoteById(String id);

  /// Удаляет заметку по ID
  Future<Result<void>> deleteNote(String id);
}
