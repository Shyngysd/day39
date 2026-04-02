/// Tests for NoteDto model and its JSON serialization
import 'package:flutter_test/flutter_test.dart';
import 'package:day39/features/notes/data/models/note_dto.dart';
import '../../../fixtures/note_fixtures.dart';

void main() {
  group('NoteDto', () {
    group('Serialization (toJson)', () {
      test('Преобразует NoteDto в JSON с сохранением всех полей', () {
        // Arrange
        final noteDto = NoteFixtures.baseNoteDto;

        // Act
        final json = noteDto.toJson();

        // Assert
        expect(json['id'], equals('1'));
        expect(json['title'], equals('Test Note'));
        expect(json['content'], equals('This is a test content'));
        expect(json['createdAt'], isNotNull);
        expect(json['updatedAt'], isNotNull);
      });

      test('Содержит null для updatedAt если его нет', () {
        // Arrange
        final noteDto = NoteFixtures.longTitleNoteDto;

        // Act
        final json = noteDto.toJson();

        // Assert
        expect(json['updatedAt'], isNull);
      });
    });

    group('Deserialization (fromJson)', () {
      test('Создает NoteDto из JSON с базовыми полями', () {
        // Arrange
        final json = NoteFixtures.baseNoteJson;

        // Act
        final noteDto = NoteDto.fromJson(json);

        // Assert
        expect(noteDto.id, equals('1'));
        expect(noteDto.title, equals('Test Note'));
        expect(noteDto.content, equals('This is a test content'));
        expect(noteDto.updatedAt, isNotNull);
      });

      test('Обрабатывает null значение updatedAt', () {
        // Arrange
        final json = NoteFixtures.noteWithoutUpdateJson;

        // Act
        final noteDto = NoteDto.fromJson(json);

        // Assert
        expect(noteDto.id, equals('2'));
        expect(noteDto.updatedAt, isNull);
      });
    });

    group('Equality', () {
      test('Два NoteDto с одинаковыми данными равны', () {
        // Arrange
        final dto1 = NoteFixtures.baseNoteDto;
        final dto2 = NoteDto(
          id: '1',
          title: 'Test Note',
          content: 'This is a test content',
          createdAt: '2024-01-15T10:30:00.000',
          updatedAt: '2024-01-15T11:45:00.000',
        );

        // Act & Assert
        expect(dto1, equals(dto2));
      });

      test('NoteDto с разными ID не равны', () {
        // Arrange
        final dto1 = NoteFixtures.baseNoteDto;
        final dto2 = NoteDto(
          id: '2',
          title: 'Test Note',
          content: 'This is a test content',
          createdAt: '2024-01-15T10:30:00.000',
          updatedAt: '2024-01-15T11:45:00.000',
        );

        // Act & Assert
        expect(dto1, isNot(equals(dto2)));
      });
    });

    group('Round trip serialization', () {
      test('DTO → JSON → DTO сохраняет данные', () {
        // Arrange
        final originalDto = NoteFixtures.baseNoteDto;

        // Act
        final json = originalDto.toJson();
        final reconstructedDto = NoteDto.fromJson(json);

        // Assert
        expect(reconstructedDto, equals(originalDto));
      });
    });
  });
}
