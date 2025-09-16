import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class UpdateTask implements UseCase<TaskEntity, UpdateTaskParams> {
  const UpdateTask(this.repository);

  final TaskRepository repository;

  @override
  Future<Either<Failure, TaskEntity>> call(UpdateTaskParams params) async {
    final validationResult = _validateParams(params);
    if (validationResult != null) {
      return Left(validationResult);
    }

    // Busca a tarefa existente
    final existingTaskResult = await repository.getTaskById(params.id);

    return existingTaskResult.fold(
      Left.new,
      (existingTask) async {
        final updatedTaskEntity = existingTask.copyWith(
          title: params.title?.trim(),
          description: params.description?.trim(),
          priority: params.priority,
          dueDate: params.dueDate,
        );

        // Atualiza a tarefa através do repositório
        return repository.updateTask(updatedTaskEntity);
      },
    );
  }

  ValidationFailure? _validateParams(UpdateTaskParams params) {
    if (params.id.trim().isEmpty) {
      return const ValidationFailure.invalidId();
    }

    // Validação do título (se fornecido)
    if (params.title != null) {
      if (params.title!.trim().isEmpty) {
        return const ValidationFailure.emptyField('título');
      }

      if (params.title!.trim().length > 100) {
        return const ValidationFailure.fieldTooLong('título', 100);
      }
    }

    // Validação da descrição (se fornecida)
    if (params.description != null && params.description!.trim().length > 500) {
      return const ValidationFailure.fieldTooLong('descrição', 500);
    }

    // Validação da data de vencimento (se fornecida)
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

class UpdateTaskParams extends Equatable {
  const UpdateTaskParams({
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
