import 'package:day39/features/notes/data/models/note_dto.dart';
import 'package:day39/features/notes/domain/entities/note.dart';

/// Test fixtures для заметок
class NoteFixtures {
  /// Базовая заметка
  static final Note baseNote = Note(
    id: '1',
    title: 'Test Note',
    content: 'This is a test content',
    createdAt: DateTime(2024, 1, 15, 10, 30),
    updatedAt: DateTime(2024, 1, 15, 11, 45),
  );

  /// Заметка с длинным название
  static final Note longTitleNote = Note(
    id: '2',
    title: 'A Very Long Title That Contains Many Words and Details About the Note',
    content: 'Content for long title note',
    createdAt: DateTime(2024, 1, 20),
    updatedAt: null,
  );

  /// Заметка с длинным контентом
  static final Note longContentNote = Note(
    id: '3',
    title: 'Research Paper',
    content:
        'This is a very long content that spans multiple lines. It contains detailed information about various topics. The content is comprehensive and includes multiple paragraphs. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    createdAt: DateTime(2024, 2, 1, 14, 20),
    updatedAt: DateTime(2024, 2, 5, 16, 0),
  );

  /// Заметка с спецсимволами
  static final Note specialCharNote = Note(
    id: '4',
    title: 'Title with émoji 🎉 and spëcial chars',
    content: 'Content with @#%^&*() and more 🚀',
    createdAt: DateTime(2024, 1, 10, 9, 0),
    updatedAt: null,
  );

  /// Минимальная заметка
  static final Note minimalNote = Note(
    id: '5',
    title: 'x',
    content: 'y',
    createdAt: DateTime(2024, 1, 1, 0, 0),
    updatedAt: null,
  );

  // ============ DTO Fixtures ============

  /// Базовая DTO заметка
  static final NoteDto baseNoteDto = NoteDto(
    id: '1',
    title: 'Test Note',
    content: 'This is a test content',
    createdAt: '2024-01-15T10:30:00.000',
    updatedAt: '2024-01-15T11:45:00.000',
  );

  /// DTO с длинным названием
  static final NoteDto longTitleNoteDto = NoteDto(
    id: '2',
    title: 'A Very Long Title That Contains Many Words and Details About the Note',
    content: 'Content for long title note',
    createdAt: '2024-01-20T00:00:00.000',
    updatedAt: null,
  );

  /// DTO с длинным контентом
  static final NoteDto longContentNoteDto = NoteDto(
    id: '3',
    title: 'Research Paper',
    content:
        'This is a very long content that spans multiple lines. It contains detailed information about various topics. The content is comprehensive and includes multiple paragraphs. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    createdAt: '2024-02-01T14:20:00.000',
    updatedAt: '2024-02-05T16:00:00.000',
  );

  /// DTO со спецсимволами
  static final NoteDto specialCharNoteDto = NoteDto(
    id: '4',
    title: 'Title with émoji 🎉 and spëcial chars',
    content: 'Content with @#%^&*() and more 🚀',
    createdAt: '2024-01-10T09:00:00.000',
    updatedAt: null,
  );

  /// Минимальная DTO заметка
  static final NoteDto minimalNoteDto = NoteDto(
    id: '5',
    title: 'x',
    content: 'y',
    createdAt: '2024-01-01T00:00:00.000',
    updatedAt: null,
  );

  /// JSON данные для базовой заметки
  static Map<String, dynamic> baseNoteJson = {
    'id': '1',
    'title': 'Test Note',
    'content': 'This is a test content',
    'createdAt': '2024-01-15T10:30:00.000',
    'updatedAt': '2024-01-15T11:45:00.000',
  };

  /// JSON данные для заметки без updatedAt
  static Map<String, dynamic> noteWithoutUpdateJson = {
    'id': '2',
    'title': 'New Note',
    'content': 'Recently created',
    'createdAt': '2024-02-10T12:00:00.000',
    'updatedAt': null,
  };
}
