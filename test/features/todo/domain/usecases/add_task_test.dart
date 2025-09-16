import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_app/core/errors/failures.dart';
import 'package:todo_app/features/todo/domain/entities/task.dart';
import 'package:todo_app/features/todo/domain/repositories/task_repository.dart';
import 'package:todo_app/features/todo/domain/usecases/add_task.dart';

import 'add_task_test.mocks.dart';

@GenerateMocks([TaskRepository])
void main() {
  late AddTask usecase;
  late MockTaskRepository mockTaskRepository;

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    usecase = AddTask(mockTaskRepository);
  });

  group('AddTask', () {
    const title = 'Test Task';
    const description = 'Test Description';
    const priority = TaskPriority.medium;
    final dueDate = DateTime(2024, 12, 31);

    final params = AddTaskParams(
      title: title,
      description: description,
      priority: priority,
      dueDate: dueDate,
    );

    test('should add TaskEntity when repository call is successful', () async {
      // arrange
      final expectedTask = TaskEntity(
        id: '1',
        title: title,
        description: description,
        isCompleted: false,
        priority: priority,
        createdAt: DateTime.now(),
        dueDate: dueDate,
      );

      when(mockTaskRepository.addTask(any))
          .thenAnswer((_) async => Right<Failure, TaskEntity>(expectedTask));

      // act
      final result = await usecase(params);

      // assert
      expect(result, Right<Failure, TaskEntity>(expectedTask));
      verify(mockTaskRepository.addTask(any));
      verifyNoMoreInteractions(mockTaskRepository);
    });

    test('should return failure when repository call fails', () async {
      const failure = ValidationFailure(
        message: 'Title cannot be empty',
        code: 'INVALID_TITLE',
      );

      when(mockTaskRepository.addTask(any))
          .thenAnswer((_) async => const Left<Failure, TaskEntity>(failure));

      final result = await usecase(params);

      expect(result, const Left<Failure, TaskEntity>(failure));
      verify(mockTaskRepository.addTask(any));
      verifyNoMoreInteractions(mockTaskRepository);
    });

    test('should pass correct parameters to repository', () async {
      final expectedTask = TaskEntity(
        id: '1',
        title: title,
        description: description,
        isCompleted: false,
        priority: priority,
        createdAt: DateTime.now(),
        dueDate: dueDate,
      );

      when(mockTaskRepository.addTask(any))
          .thenAnswer((_) async => Right<Failure, TaskEntity>(expectedTask));

      await usecase(params);

      final captured =
          verify(mockTaskRepository.addTask(captureAny)).captured.single;

      expect(captured.title, title);
      expect(captured.description, description);
      expect(captured.priority, priority);
      expect(captured.dueDate, dueDate);
      expect(captured.isCompleted, false);
      expect(captured.id, isNotEmpty);
      expect(captured.createdAt, isNotNull);
    });

    group('AddTaskParams', () {
      test('should support value equality', () {
        final params1 = AddTaskParams(
          title: title,
          description: description,
          priority: priority,
          dueDate: dueDate,
        );

        final params2 = AddTaskParams(
          title: title,
          description: description,
          priority: priority,
          dueDate: dueDate,
        );

        expect(params1, equals(params2));
      });

      test('should have correct props', () {
        final params = AddTaskParams(
          title: title,
          description: description,
          priority: priority,
          dueDate: dueDate,
        );

        expect(params.props, [title, description, priority, dueDate]);
      });

      test('should create TaskEntity with correct properties', () {
        final params = AddTaskParams(
          title: title,
          description: description,
          priority: priority,
          dueDate: dueDate,
        );

        final task = params.toTask();

        expect(task.title, equals(title));
        expect(task.description, equals(description));
        expect(task.priority, equals(priority));
        expect(task.dueDate, equals(dueDate));
        expect(task.isCompleted, isFalse);
        expect(task.id, isNotEmpty);
        expect(task.createdAt, isNotNull);
        expect(task.completedAt, isNull);
      });

      test('should create TaskEntity with empty description when not provided',
          () {
        const params = AddTaskParams(
          description: '',
          title: title,
          priority: priority,
        );

        final task = params.toTask();

        expect(task.title, equals(title));
        expect(task.description, isEmpty);
        expect(task.priority, equals(priority));
        expect(task.dueDate, isNull);
      });
    });
  });
}
