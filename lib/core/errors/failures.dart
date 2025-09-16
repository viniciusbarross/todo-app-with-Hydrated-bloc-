import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure({
    required this.message,
    this.code,
  });

  final String message;
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

class CacheFailure extends Failure {
  const CacheFailure({
    required super.message,
    super.code,
  });

  const CacheFailure.loadData()
      : super(
          message: 'Erro ao carregar dados do armazenamento local',
          code: 'CACHE_LOAD_ERROR',
        );

  const CacheFailure.saveData()
      : super(
          message: 'Erro ao salvar dados no armazenamento local',
          code: 'CACHE_SAVE_ERROR',
        );

  const CacheFailure.deleteData()
      : super(
          message: 'Erro ao deletar dados do armazenamento local',
          code: 'CACHE_DELETE_ERROR',
        );
}

class ValidationFailure extends Failure {
  const ValidationFailure({
    required super.message,
    super.code,
  });

  const ValidationFailure.emptyField(String fieldName)
      : super(
          message: 'O campo $fieldName é obrigatório',
          code: 'EMPTY_FIELD',
        );

  const ValidationFailure.fieldTooLong(String fieldName, int maxLength)
      : super(
          message: 'O campo $fieldName deve ter no máximo $maxLength caracteres',
          code: 'FIELD_TOO_LONG',
        );

  const ValidationFailure.invalidDate()
      : super(
          message: 'Data inválida fornecida',
          code: 'INVALID_DATE',
        );

  const ValidationFailure.invalidId()
      : super(
          message: 'ID inválido fornecido',
          code: 'INVALID_ID',
        );
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({
    required super.message,
    super.code,
  });

  const NotFoundFailure.task(String id)
      : super(
          message: 'Tarefa com ID $id não foi encontrada',
          code: 'TASK_NOT_FOUND',
        );
}

class NetworkFailure extends Failure {
  const NetworkFailure({
    required super.message,
    super.code,
  });

  const NetworkFailure.noConnection()
      : super(
          message: 'Sem conexão com a internet',
          code: 'NO_CONNECTION',
        );

  const NetworkFailure.timeout()
      : super(
          message: 'Tempo limite da requisição excedido',
          code: 'TIMEOUT',
        );

  const NetworkFailure.serverError()
      : super(
          message: 'Erro interno do servidor',
          code: 'SERVER_ERROR',
        );
}

class PermissionFailure extends Failure {
  const PermissionFailure({
    required super.message,
    super.code,
  });

  const PermissionFailure.storage()
      : super(
          message: 'Permissão negada para acessar o armazenamento',
          code: 'STORAGE_PERMISSION_DENIED',
        );
}

class SystemFailure extends Failure {
  const SystemFailure({
    required super.message,
    super.code,
  });

  const SystemFailure.unexpected()
      : super(
          message: 'Erro inesperado do sistema',
          code: 'UNEXPECTED_ERROR',
        );
}

