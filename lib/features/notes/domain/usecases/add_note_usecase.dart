import 'package:day39/core/result.dart';
import 'package:day39/features/notes/domain/entities/note.dart';
import 'package:day39/features/notes/domain/repositories/note_repository.dart';

/// Use Case для добавления заметки
class AddNoteUseCase {
  final NoteRepository repository;

  AddNoteUseCase(this.repository);

  /// Добавляет заметку в репозиторий
  /// Валидирует: title и content не должны быть пустыми
  Future<Result<Note>> call(Note note) async {
    // Валидация
    if (note.title.isEmpty) {
      return Failure('Title cannot be empty');
    }

    if (note.content.isEmpty) {
      return Failure('Content cannot be empty');
    }

    if (note.title.length > 100) {
      return Failure('Title must be less than 100 characters');
    }

    // Обращение к репозиторию
    return repository.addNote(note);
  }
}
