import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/task_repository.dart';

class DeleteTask implements UseCase<void, DeleteTaskParams> {
  const DeleteTask(this.repository);

  final TaskRepository repository;

  @override
  Future<Either<Failure, void>> call(DeleteTaskParams params) async {
    if (params.id.trim().isEmpty) {
      return const Left(ValidationFailure.invalidId());
    }

    return repository.deleteTask(params.id);
  }
}

class DeleteTaskParams extends Equatable {
  const DeleteTaskParams({required this.id});

  final String id;

  @override
  List<Object> get props => [id];
}
