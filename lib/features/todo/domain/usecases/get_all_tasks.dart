import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetAllTasks implements UseCase<List<TaskEntity>, NoParams> {
  const GetAllTasks(this.repository);

  final TaskRepository repository;

  @override
  Future<Either<Failure, List<TaskEntity>>> call(NoParams params) async =>
      repository.getAllTasks();
}
