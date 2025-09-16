import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetTasksByStatus
    implements UseCase<List<TaskEntity>, GetTasksByStatusParams> {
  const GetTasksByStatus(this.repository);

  final TaskRepository repository;

  @override
  Future<Either<Failure, List<TaskEntity>>> call(
          GetTasksByStatusParams params) async =>
      repository.getTasksByStatus(isCompleted: params.isCompleted);
}

class GetTasksByStatusParams extends Equatable {
  const GetTasksByStatusParams({
    required this.isCompleted,
  });

  final bool isCompleted;

  @override
  List<Object> get props => [isCompleted];
}
