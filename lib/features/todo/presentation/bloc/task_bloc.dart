import 'dart:async';

import 'package:hydrated_bloc/hydrated_bloc.dart';

import '../../../../core/usecases/usecase.dart';
import '../../data/models/task_model.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_all_tasks.dart';
import '../../domain/usecases/get_tasks_by_status.dart';
import '../../domain/usecases/toggle_task_completion.dart';
import '../../domain/usecases/update_task.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends HydratedBloc<TaskEvent, TaskState> {
  TaskBloc({
    required this.getAllTasks,
    required this.addTask,
    required this.updateTask,
    required this.deleteTask,
    required this.toggleTaskCompletion,
    required this.getTasksByStatus,
  }) : super(const TaskInitial()) {
    on<LoadTasksEvent>(_onLoadTasks);
    on<AddTaskEvent>(_onAddTask);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<DeleteTaskEvent>(_onDeleteTask);
    on<ToggleTaskCompletionEvent>(_onToggleTaskCompletion);
    on<FilterTasksByStatusEvent>(_onFilterTasksByStatus);
    on<FilterTasksByPriorityEvent>(_onFilterTasksByPriority);
    on<SortTasksByPriorityEvent>(_onSortTasksByPriority);
    on<SortTasksByCreationDateEvent>(_onSortTasksByCreationDate);
    on<ClearFiltersEvent>(_onClearFilters);
    on<SearchTasksEvent>(_onSearchTasks);
    on<GetTasksDueTodayEvent>(_onGetTasksDueToday);
    on<GetOverdueTasksEvent>(_onGetOverdueTasks);
  }

  final GetAllTasks getAllTasks;

  final AddTask addTask;

  final UpdateTask updateTask;

  final DeleteTask deleteTask;

  final ToggleTaskCompletion toggleTaskCompletion;

  final GetTasksByStatus getTasksByStatus;

  Future<void> _onLoadTasks(
    LoadTasksEvent event,
    Emitter<TaskState> emit,
  ) async {
    emit(const TaskLoading());

    final result = await getAllTasks(const NoParams());

    result.fold(
      (failure) => emit(TaskError(
        message: failure.message,
        code: failure.code,
      )),
      (tasks) => emit(TaskLoaded(tasks: tasks)),
    );
  }

  Future<void> _onAddTask(
    AddTaskEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      emit(TaskOperationInProgress(
        tasks: currentState.tasks,
        operation: TaskOperation.add,
      ));

      final result = await addTask(AddTaskParams(
        title: event.title,
        description: event.description,
        priority: event.priority,
        dueDate: event.dueDate,
      ));

      result.fold(
        (failure) => emit(TaskError(
          message: failure.message,
          code: failure.code,
        )),
        (newTask) {
          final updatedTasks = List<TaskEntity>.from(currentState.tasks)
            ..add(newTask);
          emit(TaskOperationSuccess(
            tasks: updatedTasks,
            operation: TaskOperation.add,
            message: 'Tarefa adicionada com sucesso',
          ));
          emit(TaskLoaded(tasks: updatedTasks));
        },
      );
    }
  }

  Future<void> _onUpdateTask(
    UpdateTaskEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      emit(TaskOperationInProgress(
        tasks: currentState.tasks,
        operation: TaskOperation.update,
      ));

      final result = await updateTask(UpdateTaskParams(
        id: event.id,
        title: event.title,
        description: event.description,
        priority: event.priority,
        dueDate: event.dueDate,
      ));

      result.fold(
        (failure) => emit(TaskError(
          message: failure.message,
          code: failure.code,
        )),
        (updatedTask) {
          final updatedTasks = currentState.tasks
              .map((task) => task.id == updatedTask.id ? updatedTask : task)
              .toList();
          emit(TaskOperationSuccess(
            tasks: updatedTasks,
            operation: TaskOperation.update,
            message: 'Tarefa atualizada com sucesso',
          ));
          emit(TaskLoaded(tasks: updatedTasks));
        },
      );
    }
  }

  Future<void> _onDeleteTask(
    DeleteTaskEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      emit(TaskOperationInProgress(
        tasks: currentState.tasks,
        operation: TaskOperation.delete,
      ));

      final result = await deleteTask(DeleteTaskParams(id: event.id));

      result.fold(
        (failure) => emit(TaskError(
          message: failure.message,
          code: failure.code,
        )),
        (_) {
          final updatedTasks =
              currentState.tasks.where((task) => task.id != event.id).toList();
          emit(TaskOperationSuccess(
            tasks: updatedTasks,
            operation: TaskOperation.delete,
            message: 'Tarefa removida com sucesso',
          ));
          emit(TaskLoaded(tasks: updatedTasks));
        },
      );
    }
  }

  Future<void> _onToggleTaskCompletion(
    ToggleTaskCompletionEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      emit(TaskOperationInProgress(
        tasks: currentState.tasks,
        operation: TaskOperation.toggleCompletion,
      ));

      final result = await toggleTaskCompletion(
        ToggleTaskCompletionParams(id: event.id),
      );

      result.fold(
        (failure) => emit(TaskError(
          message: failure.message,
          code: failure.code,
        )),
        (updatedTask) {
          final updatedTasks = currentState.tasks
              .map(
                (task) => task.id == updatedTask.id ? updatedTask : task,
              )
              .toList();
          emit(TaskOperationSuccess(
            tasks: updatedTasks,
            operation: TaskOperation.toggleCompletion,
            message: updatedTask.isCompleted
                ? 'Tarefa marcada como concluída'
                : 'Tarefa marcada como pendente',
          ));
          emit(TaskLoaded(tasks: updatedTasks));
        },
      );
    }
  }

  Future<void> _onFilterTasksByStatus(
    FilterTasksByStatusEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      final filteredTasks = currentState.tasks
          .where((task) => task.isCompleted == event.isCompleted)
          .toList();

      emit(currentState.copyWith(
        filteredTasks: filteredTasks,
        currentFilter:
            event.isCompleted ? TaskFilter.completed : TaskFilter.pending,
      ));
    }
  }

  Future<void> _onFilterTasksByPriority(
    FilterTasksByPriorityEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      final filteredTasks = currentState.tasks
          .where((task) => task.priority == event.priority)
          .toList();

      TaskFilter filter;
      switch (event.priority) {
        case TaskPriority.low:
          filter = TaskFilter.lowPriority;
          break;
        case TaskPriority.medium:
          filter = TaskFilter.mediumPriority;
          break;
        case TaskPriority.high:
          filter = TaskFilter.highPriority;
          break;
        case TaskPriority.critical:
          filter = TaskFilter.criticalPriority;
          break;
      }

      emit(currentState.copyWith(
        filteredTasks: filteredTasks,
        currentFilter: filter,
      ));
    }
  }

  Future<void> _onSortTasksByPriority(
    SortTasksByPriorityEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      final sortedTasks = List<TaskEntity>.from(currentState.displayTasks)
        ..sort((a, b) => b.priority.index.compareTo(a.priority.index));

      if (currentState.hasFilters) {
        emit(currentState.copyWith(filteredTasks: sortedTasks));
      } else {
        emit(currentState.copyWith(tasks: sortedTasks));
      }
    }
  }

  Future<void> _onSortTasksByCreationDate(
    SortTasksByCreationDateEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      final sortedTasks = List<TaskEntity>.from(currentState.displayTasks)
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

      if (currentState.hasFilters) {
        emit(currentState.copyWith(filteredTasks: sortedTasks));
      } else {
        emit(currentState.copyWith(tasks: sortedTasks));
      }
    }
  }

  Future<void> _onClearFilters(
    ClearFiltersEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      emit(currentState.copyWith(clearFilters: true));
    }
  }

  Future<void> _onSearchTasks(
    SearchTasksEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      if (event.query.isEmpty) {
        emit(currentState.copyWith());
        return;
      }

      final query = event.query.toLowerCase();
      final filteredTasks = currentState.tasks
          .where((task) =>
              task.title.toLowerCase().contains(query) ||
              task.description.toLowerCase().contains(query))
          .toList();

      emit(currentState.copyWith(
        filteredTasks: filteredTasks,
        searchQuery: event.query,
      ));
    }
  }

  Future<void> _onGetTasksDueToday(
    GetTasksDueTodayEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      final filteredTasks =
          currentState.tasks.where((task) => task.isDueToday).toList();

      emit(currentState.copyWith(
        filteredTasks: filteredTasks,
        currentFilter: TaskFilter.dueToday,
      ));
    }
  }

  Future<void> _onGetOverdueTasks(
    GetOverdueTasksEvent event,
    Emitter<TaskState> emit,
  ) async {
    final currentState = state;
    if (currentState is TaskLoaded) {
      final filteredTasks =
          currentState.tasks.where((task) => task.isOverdue).toList();

      emit(currentState.copyWith(
        filteredTasks: filteredTasks,
        currentFilter: TaskFilter.overdue,
      ));
    }
  }

  @override
  TaskState? fromJson(Map<String, dynamic> json) {
    try {
      final tasksJson = json['tasks'] as List<dynamic>?;
      if (tasksJson == null) {
        return null;
      }

      final tasks = tasksJson
          .map((taskJson) => _taskFromJson(taskJson as Map<String, dynamic>))
          .toList();

      return TaskLoaded(tasks: tasks);
    } catch (e) {
      return null;
      // ignore: avoid_returning_null_for_future
    }
  }

  @override
  Map<String, dynamic>? toJson(TaskState state) {
    if (state is TaskLoaded) {
      final taskModels = state.tasks
          .map((task) => TaskModel.fromEntity(task).toJson())
          .toList();
      return {'tasks': taskModels};
    }
    return null;
  }

  TaskEntity _taskFromJson(Map<String, dynamic> json) =>
      TaskModel.fromJson(json).toEntity();
}
