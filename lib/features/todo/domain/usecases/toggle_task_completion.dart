import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class ToggleTaskCompletion
    implements UseCase<TaskEntity, ToggleTaskCompletionParams> {
  const ToggleTaskCompletion(this.repository);

  final TaskRepository repository;

  @override
  Future<Either<Failure, TaskEntity>> call(
      ToggleTaskCompletionParams params) async {
    final validationResult = _validateParams(params);
    if (validationResult != null) {
      return Left(validationResult);
    }

    return repository.toggleTaskCompletion(params.id);
  }

  ValidationFailure? _validateParams(ToggleTaskCompletionParams params) {
    if (params.id.trim().isEmpty) {
      return const ValidationFailure.invalidId();
    }

    return null;
  }
}

class ToggleTaskCompletionParams extends Equatable {
  const ToggleTaskCompletionParams({
    required this.id,
  });

  final String id;

  @override
  List<Object> get props => [id];
}
