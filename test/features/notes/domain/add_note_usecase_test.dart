import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'dart:async';

import 'package:day39/core/result.dart';
import 'package:day39/features/notes/domain/entities/note.dart';
import 'package:day39/features/notes/domain/repositories/note_repository.dart';
import 'package:day39/features/notes/domain/usecases/add_note_usecase.dart';
import '../../../fixtures/note_fixtures.dart';

// Генерируем mock через mockito
class MockNoteRepository extends Mock implements NoteRepository {}

void main() {
  late AddNoteUseCase addNoteUseCase;
  late MockNoteRepository mockRepository;

  setUp(() {
    mockRepository = MockNoteRepository();
    addNoteUseCase = AddNoteUseCase(mockRepository);
  });

  group('AddNoteUseCase', () {
    group('Успешное добавление заметки', () {
      test('Добавляет валидную заметку и возвращает Success', () async {
        // Arrange
        final note = NoteFixtures.baseNote;
        when(mockRepository.addNote(note))
            .thenAnswer((_) async => Success(note));

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Success<Note>>());
        result.fold(
          (failure) => fail('Expected Success but got Failure: ${failure.message}'),
          (success) => expect(success.title, equals('Test Note')),
        );
        verify(mockRepository.addNote(note)).called(1);
      });

      test('Успешно добавляет заметку с длинным названием', () async {
        // Arrange
        final note = NoteFixtures.longTitleNote;
        when(mockRepository.addNote(note))
            .thenAnswer((_) async => Success(note));

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Success<Note>>());
        result.fold(
          (failure) => fail('Unexpected failure: ${failure.message}'),
          (success) => expect(
            success.title.length,
            greaterThan(50),
          ),
        );
        verify(mockRepository.addNote(note)).called(1);
      });

      test('Успешно добавляет заметку со спецсимволами', () async {
        // Arrange
        final note = NoteFixtures.specialCharNote;
        when(mockRepository.addNote(note))
            .thenAnswer((_) async => Success(note));

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Success<Note>>());
        result.fold(
          (failure) => fail('Unexpected failure'),
          (success) => expect(success.title, contains('🎉')),
        );
      });

      test('Успешно добавляет минимальную валидную заметку', () async {
        // Arrange
        final note = NoteFixtures.minimalNote;
        when(mockRepository.addNote(note))
            .thenAnswer((_) async => Success(note));

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Success<Note>>());
        result.fold(
          (failure) => fail('Unexpected failure'),
          (success) {
            expect(success.title, equals('x'));
            expect(success.content, equals('y'));
          },
        );
      });

      test('Успешно добавляет заметку с очень длинным контентом', () async {
        // Arrange
        final note = NoteFixtures.longContentNote;
        when(mockRepository.addNote(note))
            .thenAnswer((_) async => Success(note));

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Success<Note>>());
        result.fold(
          (failure) => fail('Unexpected failure'),
          (success) => expect(success.content.length, greaterThan(100)),
        );
      });
    });

    group('Валидация: пустое название', () {
      test('Возвращает ошибку когда title пуст', () async {
        // Arrange
        final note = Note(
          id: '1',
          title: '',
          content: 'Content',
          createdAt: DateTime.now(),
        );

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Failure<Note>>());
        result.fold(
          (failure) => expect(failure.message, equals('Title cannot be empty')),
          (success) => fail('Expected Failure but got Success'),
        );
      });

      test('Возвращает правильное сообщение об ошибке для пустого title', () async {
        // Arrange
        final note = Note(
          id: '2',
          title: '',
          content: 'Valid content',
          createdAt: DateTime.now(),
        );

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        result.fold(
          (failure) => expect(failure.message, equals('Title cannot be empty')),
          (success) => fail('Should fail'),
        );
      });
    });

    group('Валидация: пустой контент', () {
      test('Возвращает ошибку когда content пуст', () async {
        // Arrange
        final note = Note(
          id: '1',
          title: 'Title',
          content: '',
          createdAt: DateTime.now(),
        );

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Failure<Note>>());
        result.fold(
          (failure) => expect(failure.message, equals('Content cannot be empty')),
          (success) => fail('Expected Failure but got Success'),
        );
      });

      test('Возвращает правильное сообщение об ошибке для пустого content', () async {
        // Arrange
        final note = Note(
          id: '1',
          title: 'Valid title',
          content: '',
          createdAt: DateTime.now(),
        );

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        result.fold(
          (failure) => expect(failure.message, equals('Content cannot be empty')),
          (success) => fail('Should fail'),
        );
      });
    });

    group('Валидация: длинное название', () {
      test('Возвращает ошибку когда title превышает 100 символов', () async {
        // Arrange
        final note = Note(
          id: '1',
          title: 'a' * 101,
          content: 'Valid content',
          createdAt: DateTime.now(),
        );

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Failure<Note>>());
        result.fold(
          (failure) =>
              expect(failure.message, equals('Title must be less than 100 characters')),
          (success) => fail('Expected Failure but got Success'),
        );
      });

      test('Принимает title ровно в 100 символов', () async {
        // Arrange
        final note = Note(
          id: '1',
          title: 'a' * 100,
          content: 'Valid content',
          createdAt: DateTime.now(),
        );
        when(mockRepository.addNote(note))
            .thenAnswer((_) async => Success(note));

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Success<Note>>());
        verify(mockRepository.addNote(note)).called(1);
      });

      test('Отклоняет title в 101 символ', () async {
        // Arrange
        final note = Note(
          id: '1',
          title: 'a' * 101,
          content: 'Valid content',
          createdAt: DateTime.now(),
        );

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Failure<Note>>());
      });
    });

    group('Обработка ошибок от репозитория', () {
      test('Возвращает Failure если репозиторий выбросил исключение', () async {
        // Arrange
        final note = NoteFixtures.baseNote;
        when(mockRepository.addNote(note))
            .thenThrow(Exception('Database error'));

        // Act & Assert
        expect(
          () => addNoteUseCase(note),
          throwsException,
        );
      });

      test('Передает Failure от репозитория пользователю', () async {
        // Arrange
        final note = NoteFixtures.baseNote;
        final failure = Failure<Note>('Database connection failed');
        when(mockRepository.addNote(note))
            .thenAnswer((_) async => failure);

        // Act
        final result = await addNoteUseCase(note);

        // Assert
        expect(result, isA<Failure<Note>>());
        result.fold(
          (failure) => expect(failure.message, equals('Database connection failed')),
          (success) => fail('Expected failure'),
        );
      });

      test('Обрабатывает TimeoutException от репозитория', () async {
        // Arrange
        final note = NoteFixtures.baseNote;
        when(mockRepository.addNote(note))
            .thenThrow(TimeoutException('Request timeout'));

        // Act & Assert
        expect(
          () => addNoteUseCase(note),
          throwsA(isA<TimeoutException>()),
        );
      });
    });

    group('Mock repository verification', () {
      test('Вызывает репозиторий ровно один раз для валидной заметки', () async {
        // Arrange
        final note = NoteFixtures.baseNote;
        when(mockRepository.addNote(note))
            .thenAnswer((_) async => Success(note));

        // Act
        await addNoteUseCase(note);

        // Assert
        verify(mockRepository.addNote(note)).called(1);
      });

      test('Не вызывает репозиторий при валидации ошибки', () async {
        // Arrange
        final note = Note(
          id: '1',
          title: '',
          content: 'Content',
          createdAt: DateTime.now(),
        );
        var repositoryCalled = false;
        when(mockRepository.addNote(any)).thenAnswer((_) {
          repositoryCalled = true;
          return Future.value(Success(note));
        });

        // Act
        await addNoteUseCase(note);

        // Assert
        expect(repositoryCalled, isFalse, reason: 'Repository should not be called for invalid input');
      });

      test('Передает корректную заметку в репозиторий', () async {
        // Arrange
        final note = NoteFixtures.baseNote;
        when(mockRepository.addNote(note))
            .thenAnswer((_) async => Success(note));

        // Act
        await addNoteUseCase(note);

        // Assert
        verify(mockRepository.addNote(note)).called(1);
      });
    });

    group('Concurrent calls', () {
      test('Обрабатывает несколько параллельных добавлений', () async {
        // Arrange
        final note1 = NoteFixtures.baseNote;
        final note2 = NoteFixtures.longTitleNote;
        when(mockRepository.addNote(note1))
            .thenAnswer((_) async => Success(note1));
        when(mockRepository.addNote(note2))
            .thenAnswer((_) async => Success(note2));

        // Act
        final results = await Future.wait([
          addNoteUseCase(note1),
          addNoteUseCase(note2),
        ]);

        // Assert
        expect(results.length, equals(2));
        expect(results[0], isA<Success<Note>>());
        expect(results[1], isA<Success<Note>>());
      });
    });
  });
}
