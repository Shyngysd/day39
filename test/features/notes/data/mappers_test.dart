import 'package:flutter_test/flutter_test.dart';
import 'package:day39/features/notes/data/mappers/note_mapper.dart';
import 'package:day39/features/notes/data/models/note_dto.dart';
import 'package:day39/features/notes/domain/entities/note.dart';
import '../../../fixtures/note_fixtures.dart';

void main() {
  group('NoteMapper', () {
    group('toDomain', () {
      test('Маппирует базовую NoteDto в Note с сохранением всех полей', () {
        // Arrange
        final noteDto = NoteFixtures.baseNoteDto;

        // Act
        final result = NoteMapper.toDomain(noteDto);

        // Assert
        expect(result.id, equals('1'));
        expect(result.title, equals('Test Note'));
        expect(result.content, equals('This is a test content'));
        expect(result.createdAt, equals(DateTime(2024, 1, 15, 10, 30)));
        expect(result.updatedAt, equals(DateTime(2024, 1, 15, 11, 45)));
      });

      test('Маппирует NoteDto с длинным названием корректно', () {
        // Arrange
        final noteDto = NoteFixtures.longTitleNoteDto;

        // Act
        final result = NoteMapper.toDomain(noteDto);

        // Assert
        expect(result.title,
            equals('A Very Long Title That Contains Many Words and Details About the Note'));
        expect(result.id, equals('2'));
        expect(result.updatedAt, isNull);
      });

      test('Маппирует NoteDto с длинным контентом и сохраняет форматирование', () {
        // Arrange
        final noteDto = NoteFixtures.longContentNoteDto;

        // Act
        final result = NoteMapper.toDomain(noteDto);

        // Assert
        expect(result.content, isNotEmpty);
        expect(result.content.length, greaterThan(100));
        expect(result.title, equals('Research Paper'));
        expect(result.updatedAt, isNotNull);
      });

      test('Маппирует NoteDto со спецсимволами и emoji', () {
        // Arrange
        final noteDto = NoteFixtures.specialCharNoteDto;

        // Act
        final result = NoteMapper.toDomain(noteDto);

        // Assert
        expect(result.title, contains('émoji 🎉'));
        expect(result.content, contains('🚀'));
        expect(result.id, equals('4'));
      });

      test('Маппирует минимальную NoteDto с одним символом в title и content', () {
        // Arrange
        final noteDto = NoteFixtures.minimalNoteDto;

        // Act
        final result = NoteMapper.toDomain(noteDto);

        // Assert
        expect(result.title, equals('x'));
        expect(result.content, equals('y'));
        expect(result.id, equals('5'));
        expect(result.updatedAt, isNull);
      });

      test('Парсит ISO8601 даты корректно', () {
        // Arrange
        final noteDto = NoteFixtures.baseNoteDto;

        // Act
        final result = NoteMapper.toDomain(noteDto);

        // Assert
        expect(result.createdAt.year, equals(2024));
        expect(result.createdAt.month, equals(1));
        expect(result.createdAt.day, equals(15));
        expect(result.createdAt.hour, equals(10));
        expect(result.createdAt.minute, equals(30));
      });

      test('Обрабатывает null значение updatedAt', () {
        // Arrange
        final noteDto = NoteFixtures.longTitleNoteDto;

        // Act
        final result = NoteMapper.toDomain(noteDto);

        // Assert
        expect(result.updatedAt, isNull);
      });
    });

    group('toDto', () {
      test('Преобразует Note в NoteDto с сохранением всех данных', () {
        // Arrange
        final note = NoteFixtures.baseNote;

        // Act
        final result = NoteMapper.toDto(note);

        // Assert
        expect(result.id, equals(note.id));
        expect(result.title, equals(note.title));
        expect(result.content, equals(note.content));
        expect(result.createdAt, isNotNull);
        expect(result.updatedAt, isNotNull);
      });

      test('Преобразует Note в ISO8601 формат дат', () {
        // Arrange
        final note = NoteFixtures.baseNote;

        // Act
        final result = NoteMapper.toDto(note);

        // Assert
        expect(result.createdAt, contains('2024-01-15'));
        expect(result.updatedAt, contains('2024-01-15'));
      });
    });

    group('toDomainList', () {
      test('Преобразует список NoteDto в список Note', () {
        // Arrange
        final dtos = [
          NoteFixtures.baseNoteDto,
          NoteFixtures.longTitleNoteDto,
          NoteFixtures.specialCharNoteDto,
        ];

        // Act
        final results = NoteMapper.toDomainList(dtos);

        // Assert
        expect(results.length, equals(3));
        expect(results[0].title, equals('Test Note'));
        expect(results[1].title,
            equals('A Very Long Title That Contains Many Words and Details About the Note'));
        expect(results[2].title, contains('émoji'));
      });

      test('Возвращает пустой список для пустого входа', () {
        // Arrange
        final dtos = <NoteDto>[];

        // Act
        final results = NoteMapper.toDomainList(dtos);

        // Assert
        expect(results, isEmpty);
      });
    });

    group('toDtoList', () {
      test('Преобразует список Note в список NoteDto', () {
        // Arrange
        final notes = [
          NoteFixtures.baseNote,
          NoteFixtures.longContentNote,
          NoteFixtures.minimalNote,
        ];

        // Act
        final results = NoteMapper.toDtoList(notes);

        // Assert
        expect(results.length, equals(3));
        expect(results[0].title, equals('Test Note'));
        expect(results[1].title, equals('Research Paper'));
        expect(results[2].title, equals('x'));
      });
    });

    group('Bidirectional mapping', () {
      test('DTO → Domain → DTO сохраняет данные', () {
        // Arrange
        final originalDto = NoteFixtures.baseNoteDto;

        // Act
        final domain = NoteMapper.toDomain(originalDto);
        final resultDto = NoteMapper.toDto(domain);

        // Assert
        expect(resultDto.id, equals(originalDto.id));
        expect(resultDto.title, equals(originalDto.title));
        expect(resultDto.content, equals(originalDto.content));
      });

      test('Domain → DTO → Domain сохраняет данные', () {
        // Arrange
        final originalNote = NoteFixtures.baseNote;

        // Act
        final dto = NoteMapper.toDto(originalNote);
        final resultNote = NoteMapper.toDomain(dto);

        // Assert
        expect(resultNote.id, equals(originalNote.id));
        expect(resultNote.title, equals(originalNote.title));
        expect(resultNote.content, equals(originalNote.content));
      });
    });

    group('Edge cases', () {
      test('Маппирует NoteDto с пустыми строками', () {
        // Arrange
        final noteDto = NoteDto(
          id: '',
          title: '',
          content: '',
          createdAt: '2024-01-01T00:00:00.000',
        );

        // Act
        final result = NoteMapper.toDomain(noteDto);

        // Assert
        expect(result.id, isEmpty);
        expect(result.title, isEmpty);
        expect(result.content, isEmpty);
      });

      test('Маппирует NoteDto с очень длинной строкой (performance)', () {
        // Arrange
        final longString = 'a' * 10000;
        final noteDto = NoteDto(
          id: '1',
          title: longString,
          content: longString,
          createdAt: '2024-01-01T00:00:00.000',
        );

        // Act
        final result = NoteMapper.toDomain(noteDto);

        // Assert
        expect(result.title.length, equals(10000));
        expect(result.content.length, equals(10000));
      });
    });
  });
}
