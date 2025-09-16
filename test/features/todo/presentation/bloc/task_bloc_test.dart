import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_app/core/errors/failures.dart';
import 'package:todo_app/core/usecases/usecase.dart';
import 'package:todo_app/features/todo/domain/entities/task.dart';
import 'package:todo_app/features/todo/domain/usecases/add_task.dart';
import 'package:todo_app/features/todo/domain/usecases/delete_task.dart';
import 'package:todo_app/features/todo/domain/usecases/get_all_tasks.dart';
import 'package:todo_app/features/todo/domain/usecases/get_tasks_by_status.dart';
import 'package:todo_app/features/todo/domain/usecases/toggle_task_completion.dart';
import 'package:todo_app/features/todo/domain/usecases/update_task.dart';
import 'package:todo_app/features/todo/presentation/bloc/task_bloc.dart';
import 'package:todo_app/features/todo/presentation/bloc/task_event.dart';
import 'package:todo_app/features/todo/presentation/bloc/task_state.dart';

import 'task_bloc_test.mocks.dart';

@GenerateMocks([
  GetAllTasks,
  AddTask,
  UpdateTask,
  DeleteTask,
  ToggleTaskCompletion,
  GetTasksByStatus,
])
void main() {
  late TaskBloc bloc;
  late MockGetAllTasks mockGetAllTasks;
  late MockAddTask mockAddTask;
  late MockUpdateTask mockUpdateTask;
  late MockDeleteTask mockDeleteTask;
  late MockToggleTaskCompletion mockToggleTaskCompletion;
  late MockGetTasksByStatus mockGetTasksByStatus;

  setUp(() {
    mockGetAllTasks = MockGetAllTasks();
    mockAddTask = MockAddTask();
    mockUpdateTask = MockUpdateTask();
    mockDeleteTask = MockDeleteTask();
    mockToggleTaskCompletion = MockToggleTaskCompletion();
    mockGetTasksByStatus = MockGetTasksByStatus();

    bloc = TaskBloc(
      getAllTasks: mockGetAllTasks,
      addTask: mockAddTask,
      updateTask: mockUpdateTask,
      deleteTask: mockDeleteTask,
      toggleTaskCompletion: mockToggleTaskCompletion,
      getTasksByStatus: mockGetTasksByStatus,
    );
  });

  tearDown(() {
    bloc.close();
  });

  group('TaskBloc', () {
    final task1 = TaskEntity(
      id: '1',
      title: 'Task 1',
      description: 'Description 1',
      isCompleted: false,
      priority: TaskPriority.medium,
      createdAt: DateTime.now(),
    );

    final task2 = TaskEntity(
      id: '2',
      title: 'Task 2',
      description: 'Description 2',
      isCompleted: true,
      priority: TaskPriority.high,
      createdAt: DateTime.now(),
    );

    final tasks = [task1, task2];

    test('initial state should be TaskInitial', () {
      expect(bloc.state, equals(const TaskInitial()));
    });

    group('LoadTasksEvent', () {
      blocTest<TaskBloc, TaskState>(
        'should emit [TaskLoading, TaskLoaded] when loading tasks is successful',
        // ignore: lines_longer_than_80_chars
        build: () {
          when(mockGetAllTasks(any))
              .thenAnswer((_) async => Right<Failure, List<TaskEntity>>(tasks));
          return bloc;
        },
        act: (bloc) => bloc.add(const LoadTasksEvent()),
        expect: () => [
          const TaskLoading(),
          TaskLoaded(tasks: tasks),
        ],
        verify: (_) {
          verify(mockGetAllTasks(const NoParams()));
        },
      );

      blocTest<TaskBloc, TaskState>(
        'should emit [TaskLoading, TaskError] when loading tasks fails',
        build: () {
          when(mockGetAllTasks(any)).thenAnswer(
            (_) async => const Left<Failure, List<TaskEntity>>(
              CacheFailure(
                message: 'Failed to load tasks',
                code: 'CACHE_ERROR',
              ),
            ),
          );
          return bloc;
        },
        act: (bloc) => bloc.add(const LoadTasksEvent()),
        expect: () => [
          const TaskLoading(),
          const TaskError(
            message: 'Failed to load tasks',
            code: 'CACHE_ERROR',
          ),
        ],
      );
    });

    group('AddTaskEvent', () {
      const title = 'New Task';
      const description = 'New Description';
      const priority = TaskPriority.high;

      final newTask = TaskEntity(
        id: '3',
        title: title,
        description: description,
        isCompleted: false,
        priority: priority,
        createdAt: DateTime.now(),
      );

      blocTest<TaskBloc, TaskState>(
        'should emit [TaskOperationInProgress, TaskOperationSuccess, TaskLoaded]'
        ' when adding a task is successful', // ignore: lines_longer_than_80_chars
        build: () {
          when(mockAddTask(any))
              .thenAnswer((_) async => Right<Failure, TaskEntity>(newTask));
          return bloc;
        },
        seed: () => TaskLoaded(tasks: tasks),
        act: (bloc) => bloc.add(const AddTaskEvent(
          title: title,
          description: description,
          priority: priority,
        )),
        expect: () => [
          TaskOperationInProgress(
            tasks: tasks,
            operation: TaskOperation.add,
          ),
          TaskOperationSuccess(
            tasks: [...tasks, newTask],
            operation: TaskOperation.add,
            message: 'Tarefa adicionada com sucesso',
          ),
          TaskLoaded(tasks: [...tasks, newTask]),
        ],
        verify: (_) {
          verify(mockAddTask(any));
        },
      );

      blocTest<TaskBloc, TaskState>(
        'should emit [TaskOperationInProgress, TaskError] when adding a task '
        'fails', // ignore: lines_longer_than_80_chars
        build: () {
          when(mockAddTask(any)).thenAnswer(
            (_) async => const Left<Failure, TaskEntity>(
              ValidationFailure(
                message: 'Title cannot be empty',
                code: 'INVALID_TITLE',
              ),
            ),
          );
          return bloc;
        },
        seed: () => TaskLoaded(tasks: tasks),
        act: (bloc) => bloc.add(const AddTaskEvent(
          title: title,
          description: description,
          priority: priority,
        )),
        expect: () => [
          TaskOperationInProgress(
            tasks: tasks,
            operation: TaskOperation.add,
          ),
          const TaskError(
            message: 'Title cannot be empty',
            code: 'INVALID_TITLE',
          ),
        ],
      );
    });

    group('DeleteTaskEvent', () {
      blocTest<TaskBloc, TaskState>(
        'should emit [TaskOperationInProgress, TaskOperationSuccess, TaskLoaded]'
        ' when deleting a task is successful', // ignore: lines_longer_than_80_chars
        build: () {
          when(mockDeleteTask(any))
              .thenAnswer((_) async => const Right<Failure, void>(null));
          return bloc;
        },
        seed: () => TaskLoaded(tasks: tasks),
        act: (bloc) => bloc.add(const DeleteTaskEvent(id: '1')),
        expect: () => [
          TaskOperationInProgress(
            tasks: tasks,
            operation: TaskOperation.delete,
          ),
          TaskOperationSuccess(
            tasks: [task2],
            operation: TaskOperation.delete,
            message: 'Tarefa removida com sucesso',
          ),
          TaskLoaded(tasks: [task2]),
        ],
        verify: (_) {
          verify(mockDeleteTask(const DeleteTaskParams(id: '1')));
        },
      );
    });

    group('ToggleTaskCompletionEvent', () {
      final updatedTask = task1.copyWith(isCompleted: true);

      blocTest<TaskBloc, TaskState>(
        'should emit [TaskOperationInProgress, TaskOperationSuccess, TaskLoaded]'
        ' when toggling task completion is successful', // ignore: lines_longer_than_80_chars
        build: () {
          when(mockToggleTaskCompletion(any))
              .thenAnswer((_) async => Right<Failure, TaskEntity>(updatedTask));
          return bloc;
        },
        seed: () => TaskLoaded(tasks: tasks),
        act: (bloc) => bloc.add(const ToggleTaskCompletionEvent(id: '1')),
        expect: () => [
          TaskOperationInProgress(
            tasks: tasks,
            operation: TaskOperation.toggleCompletion,
          ),
          TaskOperationSuccess(
            tasks: [updatedTask, task2],
            operation: TaskOperation.toggleCompletion,
            message: 'Tarefa marcada como concluída',
          ),
          TaskLoaded(tasks: [updatedTask, task2]),
        ],
        verify: (_) {
          verify(mockToggleTaskCompletion(
            const ToggleTaskCompletionParams(id: '1'),
          ));
        },
      );
    });

    group('FilterTasksByStatusEvent', () {
      blocTest<TaskBloc, TaskState>(
        'should filter tasks by completed status',
        build: () => bloc,
        seed: () => TaskLoaded(tasks: tasks),
        act: (bloc) =>
            bloc.add(const FilterTasksByStatusEvent(isCompleted: true)),
        expect: () => [
          TaskLoaded(
            tasks: tasks,
            filteredTasks: [task2],
            currentFilter: TaskFilter.completed,
          ),
        ],
      );

      blocTest<TaskBloc, TaskState>(
        'should filter tasks by pending status',
        build: () => bloc,
        seed: () => TaskLoaded(tasks: tasks),
        act: (bloc) =>
            bloc.add(const FilterTasksByStatusEvent(isCompleted: false)),
        expect: () => [
          TaskLoaded(
            tasks: tasks,
            filteredTasks: [task1],
            currentFilter: TaskFilter.pending,
          ),
        ],
      );
    });

    group('SearchTasksEvent', () {
      blocTest<TaskBloc, TaskState>(
        'should filter tasks by search query',
        build: () => bloc,
        seed: () => TaskLoaded(tasks: tasks),
        act: (bloc) => bloc.add(const SearchTasksEvent(query: 'Task 1')),
        expect: () => [
          TaskLoaded(
            tasks: tasks,
            filteredTasks: [task1],
            searchQuery: 'Task 1',
          ),
        ],
      );

      blocTest<TaskBloc, TaskState>(
        'should clear search when query is empty',
        build: () => bloc,
        seed: () => TaskLoaded(
          tasks: tasks,
          filteredTasks: [task1],
          searchQuery: 'Task 1',
        ),
        act: (bloc) => bloc.add(const SearchTasksEvent(query: '')),
        expect: () => [
          TaskLoaded(
            tasks: tasks,
          ),
        ],
      );
    });

    group('ClearFiltersEvent', () {
      blocTest<TaskBloc, TaskState>(
        'should clear all filters',
        build: () => bloc,
        seed: () => TaskLoaded(
          tasks: tasks,
          filteredTasks: [task1],
          currentFilter: TaskFilter.pending,
          searchQuery: 'Task 1',
        ),
        act: (bloc) => bloc.add(const ClearFiltersEvent()),
        expect: () => [
          TaskLoaded(
            tasks: tasks,
          ),
        ],
      );
    });

    group('SortTasksByPriorityEvent', () {
      final lowPriorityTask = TaskEntity(
        id: '3',
        title: 'Low Priority Task',
        description: 'Description',
        isCompleted: false,
        priority: TaskPriority.low,
        createdAt: DateTime.now(),
      );

      final unsortedTasks = [task1, lowPriorityTask, task2];
      final sortedTasks = [task2, task1, lowPriorityTask]; // high, medium, low

      blocTest<TaskBloc, TaskState>(
        'should sort tasks by priority (high to low)',
        build: () => bloc,
        seed: () => TaskLoaded(tasks: unsortedTasks),
        act: (bloc) => bloc.add(const SortTasksByPriorityEvent()),
        expect: () => [
          TaskLoaded(tasks: sortedTasks),
        ],
      );
    });
  });

  group('TaskBloc JSON serialization', () {
    final task = TaskEntity(
      id: '1',
      title: 'Test Task',
      description: 'Test Description',
      isCompleted: false,
      priority: TaskPriority.medium,
      createdAt: DateTime(2024),
    );

    test('should serialize TaskLoaded state to JSON', () {
      final state = TaskLoaded(tasks: [task]);
      final json = bloc.toJson(state);

      expect(json, isNotNull);
      expect(json!['tasks'], isA<List<Map<String, dynamic>>>());
      expect(json['tasks'].length, 1);
    });

    test('should deserialize JSON to TaskLoaded state', () {
      final json = {
        'tasks': [
          {
            'id': '1',
            'title': 'Test Task',
            'description': 'Test Description',
            'isCompleted': false,
            'priority': 1, // TaskPriority.medium.index
            'createdAt': '2024-01-01T00:00:00.000',
            'completedAt': null,
            'dueDate': null,
          }
        ]
      };

      final state = bloc.fromJson(json);

      expect(state, isA<TaskLoaded>());
      final loadedState = state! as TaskLoaded;
      expect(loadedState.tasks.length, 1);
      expect(loadedState.tasks.first.id, '1');
      expect(loadedState.tasks.first.title, 'Test Task');
    });

    test('should return null for non-TaskLoaded states', () {
      const state = TaskInitial();
      final json = bloc.toJson(state);

      expect(json, isNull);
    });

    test('should return null for invalid JSON', () {
      final json = {'invalid': 'data'};
      final state = bloc.fromJson(json);

      expect(state, isNull);
    });
  });
}
