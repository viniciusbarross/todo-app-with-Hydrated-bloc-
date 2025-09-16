import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

/// A use case for adding a new task.
class AddTask implements UseCase<TaskEntity, AddTaskParams> {
  /// Creates an [AddTask] use case.
  const AddTask(this.repository);

  /// The repository for task operations.
  final TaskRepository repository;
  static const _uuid = Uuid();

  /// Executes the use case to add a task.
  @override
  Future<Either<Failure, TaskEntity>> call(AddTaskParams params) async {
    final validationResult = _validateParams(params);
    if (validationResult != null) {
      return Left(validationResult);
    }

    final task = TaskEntity(
      id: _uuid.v4(),
      title: params.title.trim(),
      description: params.description.trim(),
      isCompleted: false,
      priority: params.priority,
      createdAt: DateTime.now(),
      dueDate: params.dueDate,
    );

    return repository.addTask(task);
  }

  ValidationFailure? _validateParams(AddTaskParams params) {
    if (params.title.trim().isEmpty) {
      return const ValidationFailure.emptyField('título');
    }

    if (params.title.trim().length > 100) {
      return const ValidationFailure.fieldTooLong('título', 100);
    }

    if (params.description.trim().length > 500) {
      return const ValidationFailure.fieldTooLong('descrição', 500);
    }

    if (params.dueDate != null) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      if (params.dueDate!.isBefore(today)) {
        return const ValidationFailure.invalidDate();
      }
    }

    return null;
  }
}

/// Parameters for the [AddTask] use case.
class AddTaskParams extends Equatable {
  /// Creates parameters for adding a task.
  const AddTaskParams({
    required this.title,
    required this.description,
    required this.priority,
    this.dueDate,
  });

  /// The title of the task.
  final String title;

  /// The description of the task.
  final String description;

  /// The priority of the task.
  final TaskPriority priority;

  /// The optional due date for the task.
  final DateTime? dueDate;

  TaskEntity toTask() => TaskEntity(
        id: const Uuid().v4(),
        title: title.trim(),
        description: description.trim(),
        isCompleted: false,
        priority: priority,
        createdAt: DateTime.now(),
        dueDate: dueDate,
      );

  @override
  List<Object?> get props => [title, description, priority, dueDate];
}
