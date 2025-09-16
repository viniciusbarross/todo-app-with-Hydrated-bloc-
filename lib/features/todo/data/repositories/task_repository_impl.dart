import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_data_source.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  const TaskRepositoryImpl({
    required this.localDataSource,
  });

  final TaskLocalDataSource localDataSource;

  @override
  Future<Either<Failure, List<TaskEntity>>> getAllTasks() async {
    try {
      final taskModels = await localDataSource.getAllTasks();
      final tasks = taskModels.map((model) => model.toEntity()).toList();
      return Right(tasks);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> getTaskById(String id) async {
    try {
      final taskModel = await localDataSource.getTaskById(id);
      return Right(taskModel.toEntity());
    } on CacheException catch (e) {
      if (e.code == 'TASK_NOT_FOUND') {
        return Left(NotFoundFailure.task(id));
      }
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> addTask(TaskEntity task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      final addedTaskModel = await localDataSource.addTask(taskModel);
      return Right(addedTaskModel.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> updateTask(TaskEntity task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      final updatedTaskModel = await localDataSource.updateTask(taskModel);
      return Right(updatedTaskModel.toEntity());
    } on CacheException catch (e) {
      if (e.code == 'TASK_NOT_FOUND') {
        return Left(NotFoundFailure.task(task.id));
      }
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, void>> deleteTask(String id) async {
    try {
      await localDataSource.deleteTask(id);
      return const Right(null);
    } on CacheException catch (e) {
      if (e.code == 'TASK_NOT_FOUND') {
        return Left(NotFoundFailure.task(id));
      }
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasksByStatus(
      {required bool isCompleted}) async {
    try {
      final taskModels =
          await localDataSource.getTasksByStatus(isCompleted: isCompleted);
      final tasks = taskModels.map((model) => model.toEntity()).toList();
      return Right(tasks);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasksByPriority(
      TaskPriority priority) async {
    try {
      final taskModels = await localDataSource.getTasksByPriority(priority);
      final tasks = taskModels.map((model) => model.toEntity()).toList();
      return Right(tasks);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasksByDueDate(
      DateTime date) async {
    try {
      final taskModels = await localDataSource.getTasksByDueDate(date);
      final tasks = taskModels.map((model) => model.toEntity()).toList();
      return Right(tasks);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasksOrderedByPriority() async {
    try {
      final taskModels = await localDataSource.getTasksOrderedByPriority();
      final tasks = taskModels.map((model) => model.toEntity()).toList();
      return Right(tasks);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>>
      getTasksOrderedByCreationDate() async {
    try {
      final taskModels = await localDataSource.getTasksOrderedByCreationDate();
      final tasks = taskModels.map((model) => model.toEntity()).toList();
      return Right(tasks);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> markTaskAsCompleted(String id) async {
    try {
      final taskModel = await localDataSource.getTaskById(id);
      final completedTaskEntity = taskModel.toEntity().markAsCompleted();
      final updatedTaskModel = TaskModel.fromEntity(completedTaskEntity);
      final result = await localDataSource.updateTask(updatedTaskModel);
      return Right(result.toEntity());
    } on CacheException catch (e) {
      if (e.code == 'TASK_NOT_FOUND') {
        return Left(NotFoundFailure.task(id));
      }
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> markTaskAsIncomplete(String id) async {
    try {
      final taskModel = await localDataSource.getTaskById(id);
      final incompleteTaskEntity = taskModel.toEntity().markAsIncomplete();
      final updatedTaskModel = TaskModel.fromEntity(incompleteTaskEntity);
      final result = await localDataSource.updateTask(updatedTaskModel);
      return Right(result.toEntity());
    } on CacheException catch (e) {
      if (e.code == 'TASK_NOT_FOUND') {
        return Left(NotFoundFailure.task(id));
      }
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return const Left(SystemFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> toggleTaskCompletion(String id) async {
    try {
      final taskModel = await localDataSource.getTaskById(id);
      final taskEntity = taskModel.toEntity();

      final updatedTaskEntity = taskEntity.isCompleted
          ? taskEntity.markAsIncomplete()
          : taskEntity.markAsCompleted();

      final updatedTaskModel = TaskModel.fromEntity(updatedTaskEntity);
      final result = await localDataSource.updateTask(updatedTaskModel);
      return Right(result.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    }
  }
}
