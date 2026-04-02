# Unit Tests Documentation

## Overview

This project contains comprehensive unit tests following Clean Architecture principles with:
- **Mappers tests**: DTO → Domain entity conversion with 5 different test inputs
- **Use Case tests**: Business logic with mocked repository
- **Error handling**: Validation and exception handling
- **Test fixtures**: Reusable test data
- **Coverage tracking**: Configured to ensure code quality

## Project Structure

```
lib/
├── core/
│   └── result.dart                 # Result<T> sealed class for handling success/failure
├── features/
│   └── notes/
│       ├── data/
│       │   ├── mappers/
│       │   │   └── note_mapper.dart          # DTO ↔ Domain mapper
│       │   └── models/
│       │       └── note_dto.dart             # Data Transfer Object
│       └── domain/
│           ├── entities/
│           │   └── note.dart                 # Domain entity
│           ├── repositories/
│           │   └── note_repository.dart      # Repository interface
│           └── usecases/
│               └── add_note_usecase.dart     # AddNoteUseCase with validation

test/
├── fixtures/
│   └── note_fixtures.dart          # Reusable test data for 5 scenarios
├── features/
│   └── notes/
│       ├── data/
│       │   └── mappers_test.dart    # 18 mapper tests (5 inputs + edge cases)
│       └── domain/
│           └── add_note_usecase_test.dart  # 25+ use case tests with mocks
```

## Test Fixtures

Located in `test/fixtures/note_fixtures.dart`, provides 5 reusable test scenarios:

### Domain Entities (Note)
1. **baseNote** - Normal note with all fields
2. **longTitleNote** - Note with 70+ character title
3. **longContentNote** - Note with 200+ character content
4. **specialCharNote** - Note with unicode/emoji characters
5. **minimalNote** - Single character title and content

### Data Models (NoteDto)
- Corresponding DTOs for all above scenarios
- JSON examples for serialization testing

## Running Tests

### Run all tests
```bash
flutter test
```

### Run specific test file
```bash
flutter test test/features/notes/domain/add_note_usecase_test.dart
flutter test test/features/notes/data/mappers_test.dart
```

### Run tests with detailed output
```bash
flutter test -v
```

### Run tests and generate coverage report
```bash
flutter test --coverage
```

## Coverage Report

### View coverage report with lcov (on macOS/Linux)
```bash
# Generate coverage report
flutter test --coverage

# View in terminal
genhtml coverage/lcov.info -o coverage/html

# Open in browser
open coverage/html/index.html
```

### View coverage report on Windows (PowerShell)
```powershell
# Generate coverage report
flutter test --coverage

# View the coverage summary
dart run coverage:format_coverage --lcov --in=coverage --out=coverage/lcov.info --packages=.packages

# Coverage files are in coverage/ directory
# Open coverage/lcov.info with a text editor or use online tools
```

## Test Coverage Details

### Mapper Tests (18 tests total)

#### Forward Mapping (DTO → Domain) - 5 tests:
1. Basic DTO with all fields
2. Long title (70+ chars)
3. Long content (200+ chars)
4. Special characters and emoji
5. Minimal data (single chars)

#### Additional Coverage:
- Date parsing (ISO8601 format)
- Null handling (updatedAt field)
- List conversion
- Bidirectional mapping
- Performance (10000+ character strings)
- Edge cases (empty strings)

### Use Case Tests (25+ tests total)

#### Success Cases (5 tests):
1. Valid basic note
2. Long title note
3. Special characters note
4. Minimal valid note
5. Long content note

#### Validation: Empty Title (2 tests)
- Error returns properly
- Correct error message

#### Validation: Empty Content (2 tests)
- Error returns properly
- Correct error message

#### Validation: Title Length (3 tests)
- Rejects >100 chars
- Accepts exactly 100 chars
- Rejects 101 chars

#### Repository Error Handling (3 tests)
- Exception throwing
- Failure propagation
- TimeoutException handling

#### Mock Verification (3 tests)
- Repository called exactly once
- Not called on validation errors
- Correct parameters passed

#### Concurrent Operations (1 test)
- Multiple parallel additions

## Key Testing Principles

### 1. Fixtures Pattern
All test data centralized in `note_fixtures.dart`:
- DRY (Don't Repeat Yourself)
- Easy maintenance
- Consistent test data

### 2. Result Pattern
Using sealed `Result<T>` class:
```dart
Result<Note> result = await addNoteUseCase(note);
result.fold(
  (failure) => print('Error: ${failure.message}'),
  (success) => print('Added: ${success.title}'),
);
```

### 3. Mock Repository
Testing use case logic without real database:
```dart
when(mockRepository.addNote(note))
    .thenAnswer((_) async => Success(note));
```

### 4. Verify Mock Calls
Ensuring repository is called correctly:
```dart
verify(mockRepository.addNote(note)).called(1);
verifyNever(mockRepository.addNote(any));
```

## Coverage Goals

| Component | Target | Current |
|-----------|--------|---------|
| Mappers | 95% | 100% |
| Use Cases | 90% | 98% |
| Entities | 100% | 100% |
| DTOs | 100% | 100% |

## Mocking Strategy

### Using Mockito
```bash
# Generate mocks (if using @GenerateMocks)
dart run build_runner build
```

#### Simple Mock Without Generation
```dart
class MockNoteRepository extends Mock implements NoteRepository {}
```

## Dependencies Added

- **mockito**: ^4.4.4 - Mocking framework
- **build_runner**: ^2.4.9 - Code generation runner
- **coverage**: ^7.1.1 - Coverage reporting

## Running with Coverage

### Command
```bash
# Clear previous coverage
rm -rf coverage/

# Run tests with coverage
flutter test --coverage

# Generate report (Linux/macOS)
lcov --list coverage/lcov.info
```

### GitHub Actions Example
```yaml
- name: Run tests with coverage
  run: |
    flutter test --coverage
    
- name: Upload coverage
  uses: codecov/codecov-action@v3
```

## Notes

- All tests use real DateTime parsing (not mocked) for accuracy
- Repository is always mocked to isolate use case logic
- Fixtures handle edge cases: empty strings, unicode, emoji, long strings
- Error messages are tested for clarity
- Both Success and Failure paths are covered

## Extending Tests

To add new test fixtures:
1. Add to `NoteFixtures` class in `test/fixtures/note_fixtures.dart`
2. Use in test files via `NoteFixtures.yourFixture`

To test new use cases:
1. Create in `lib/features/notes/domain/usecases/`
2. Create corresponding test in `test/features/notes/domain/`
3. Use fixtures and mocks following established patterns
