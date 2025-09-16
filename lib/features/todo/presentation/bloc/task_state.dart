import 'package:equatable/equatable.dart';

import '../../domain/entities/task.dart';

abstract class TaskState extends Equatable {
  const TaskState();

  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {
  const TaskInitial();
}

class TaskLoading extends TaskState {
  const TaskLoading();
}

class TaskLoaded extends TaskState {
  const TaskLoaded({
    required this.tasks,
    this.filteredTasks,
    this.currentFilter,
    this.searchQuery,
  });

  final List<TaskEntity> tasks;

  final List<TaskEntity>? filteredTasks;

  final TaskFilter? currentFilter;

  final String? searchQuery;

  List<TaskEntity> get displayTasks => filteredTasks ?? tasks;

  bool get hasFilters =>
      currentFilter != null || (searchQuery != null && searchQuery!.isNotEmpty);

  TaskLoaded copyWith({
    List<TaskEntity>? tasks,
    List<TaskEntity>? filteredTasks,
    TaskFilter? currentFilter,
    String? searchQuery,
    bool clearFilters = false,
  }) =>
      TaskLoaded(
        tasks: tasks ?? this.tasks,
        filteredTasks:
            clearFilters ? null : (filteredTasks ?? this.filteredTasks),
        currentFilter:
            clearFilters ? null : (currentFilter ?? this.currentFilter),
        searchQuery: clearFilters ? null : (searchQuery ?? this.searchQuery),
      );

  @override
  List<Object?> get props => [tasks, filteredTasks, currentFilter, searchQuery];
}

class TaskError extends TaskState {
  const TaskError({
    required this.message,
    this.code,
  });

  final String message;

  final String? code;

  @override
  List<Object?> get props => [message, code];
}

class TaskOperationInProgress extends TaskState {
  const TaskOperationInProgress({
    required this.tasks,
    required this.operation,
  });

  final List<TaskEntity> tasks;

  final TaskOperation operation;

  @override
  List<Object> get props => [tasks, operation];
}

class TaskOperationSuccess extends TaskState {
  const TaskOperationSuccess({
    required this.tasks,
    required this.operation,
    this.message,
  });

  final List<TaskEntity> tasks;

  final TaskOperation operation;

  final String? message;

  @override
  List<Object?> get props => [tasks, operation, message];
}

enum TaskFilter {
  pending,

  completed,

  lowPriority,

  mediumPriority,

  highPriority,

  criticalPriority,

  dueToday,

  overdue;

  String get displayName {
    switch (this) {
      case TaskFilter.pending:
        return 'Pendentes';
      case TaskFilter.completed:
        return 'Concluídas';
      case TaskFilter.lowPriority:
        return 'Prioridade Baixa';
      case TaskFilter.mediumPriority:
        return 'Prioridade Média';
      case TaskFilter.highPriority:
        return 'Prioridade Alta';
      case TaskFilter.criticalPriority:
        return 'Prioridade Crítica';
      case TaskFilter.dueToday:
        return 'Vencem Hoje';
      case TaskFilter.overdue:
        return 'Atrasadas';
    }
  }
}

enum TaskOperation {
  add,

  update,

  delete,

  toggleCompletion,

  filter,

  search,

  sort;

  String get displayName {
    switch (this) {
      case TaskOperation.add:
        return 'Adicionar';
      case TaskOperation.update:
        return 'Atualizar';
      case TaskOperation.delete:
        return 'Deletar';
      case TaskOperation.toggleCompletion:
        return 'Alternar Status';
      case TaskOperation.filter:
        return 'Filtrar';
      case TaskOperation.search:
        return 'Buscar';
      case TaskOperation.sort:
        return 'Ordenar';
    }
  }
}
