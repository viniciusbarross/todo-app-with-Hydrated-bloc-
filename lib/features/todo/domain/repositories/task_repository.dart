import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/task.dart';

/// Abstract repository for managing tasks.
abstract class TaskRepository {
  /// Retrieves all tasks.
  Future<Either<Failure, List<TaskEntity>>> getAllTasks();

  /// Retrieves a single task by its ID.
  Future<Either<Failure, TaskEntity>> getTaskById(String id);

  /// Adds a new task.
  Future<Either<Failure, TaskEntity>> addTask(TaskEntity task);

  /// Updates an existing task.
  Future<Either<Failure, TaskEntity>> updateTask(TaskEntity task);

  /// Deletes a task by its ID.
  Future<Either<Failure, void>> deleteTask(String id);

  /// Retrieves tasks based on their completion status.
  Future<Either<Failure, List<TaskEntity>>> getTasksByStatus(
      {required bool isCompleted});

  /// Toggles the completion status of a task.
  Future<Either<Failure, TaskEntity>> toggleTaskCompletion(String id);

  // Métodos que estavam faltando na abstração
  /// Marks a task as completed.
  Future<Either<Failure, TaskEntity>> markTaskAsCompleted(String id);

  /// Marks a task as incomplete.
  Future<Either<Failure, TaskEntity>> markTaskAsIncomplete(String id);

  /// Retrieves tasks filtered by a specific priority.
  Future<Either<Failure, List<TaskEntity>>> getTasksByPriority(
      TaskPriority priority);

  /// Retrieves tasks filtered by a specific due date.
  Future<Either<Failure, List<TaskEntity>>> getTasksByDueDate(DateTime date);

  /// Retrieves tasks ordered by priority (highest to lowest).
  Future<Either<Failure, List<TaskEntity>>> getTasksOrderedByPriority();

  /// Retrieves tasks ordered by creation date (newest first).
  Future<Either<Failure, List<TaskEntity>>> getTasksOrderedByCreationDate();
}
