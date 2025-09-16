import 'package:equatable/equatable.dart';

import '../../domain/entities/task.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

class LoadTasksEvent extends TaskEvent {
  const LoadTasksEvent();
}

class AddTaskEvent extends TaskEvent {
  const AddTaskEvent({
    required this.title,
    required this.description,
    required this.priority,
    this.dueDate,
  });

  final String title;

  final String description;

  final TaskPriority priority;

  final DateTime? dueDate;

  @override
  List<Object?> get props => [title, description, priority, dueDate];
}

class UpdateTaskEvent extends TaskEvent {
  const UpdateTaskEvent({
    required this.id,
    this.title,
    this.description,
    this.priority,
    this.dueDate,
  });

  final String id;

  final String? title;

  final String? description;

  final TaskPriority? priority;

  final DateTime? dueDate;

  @override
  List<Object?> get props => [id, title, description, priority, dueDate];
}

class DeleteTaskEvent extends TaskEvent {
  const DeleteTaskEvent({
    required this.id,
  });

  final String id;

  @override
  List<Object> get props => [id];
}

class ToggleTaskCompletionEvent extends TaskEvent {
  const ToggleTaskCompletionEvent({
    required this.id,
  });

  final String id;

  @override
  List<Object> get props => [id];
}

class FilterTasksByStatusEvent extends TaskEvent {
  const FilterTasksByStatusEvent({
    required this.isCompleted,
  });

  final bool isCompleted;

  @override
  List<Object> get props => [isCompleted];
}

class FilterTasksByPriorityEvent extends TaskEvent {
  const FilterTasksByPriorityEvent({
    required this.priority,
  });

  final TaskPriority priority;

  @override
  List<Object> get props => [priority];
}

class SortTasksByPriorityEvent extends TaskEvent {
  const SortTasksByPriorityEvent();
}

class SortTasksByCreationDateEvent extends TaskEvent {
  const SortTasksByCreationDateEvent();
}

class ClearFiltersEvent extends TaskEvent {
  const ClearFiltersEvent();
}

class SearchTasksEvent extends TaskEvent {
  const SearchTasksEvent({
    required this.query,
  });

  final String query;

  @override
  List<Object> get props => [query];
}

class GetTasksDueTodayEvent extends TaskEvent {
  const GetTasksDueTodayEvent();
}

class GetOverdueTasksEvent extends TaskEvent {
  const GetOverdueTasksEvent();
}

