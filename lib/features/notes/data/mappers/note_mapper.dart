import 'package:day39/features/notes/data/models/note_dto.dart';
import 'package:day39/features/notes/domain/entities/note.dart';

/// Маппер для преобразования NoteDto → Note
class NoteMapper {
  /// Преобразует NoteDto в Domain Entity Note
  static Note toDomain(NoteDto dto) {
    return Note(
      id: dto.id,
      title: dto.title,
      content: dto.content,
      createdAt: DateTime.parse(dto.createdAt),
      updatedAt: dto.updatedAt != null ? DateTime.parse(dto.updatedAt!) : null,
    );
  }

  /// Преобразует Domain Entity Note в NoteDto
  static NoteDto toDto(Note note) {
    return NoteDto(
      id: note.id,
      title: note.title,
      content: note.content,
      createdAt: note.createdAt.toIso8601String(),
      updatedAt: note.updatedAt?.toIso8601String(),
    );
  }

  /// Преобразует список NoteDto в список Domain Entity Notes
  static List<Note> toDomainList(List<NoteDto> dtos) {
    return dtos.map((dto) => toDomain(dto)).toList();
  }

  /// Преобразует список Domain Entity Notes в список NoteDto
  static List<NoteDto> toDtoList(List<Note> notes) {
    return notes.map((note) => toDto(note)).toList();
  }
}
