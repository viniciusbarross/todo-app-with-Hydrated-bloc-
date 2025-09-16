import 'package:hive/hive.dart';

import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/task.dart';
import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>> getAllTasks();

  Future<TaskModel> getTaskById(String id);

  Future<TaskModel> addTask(TaskModel task);

  Future<TaskModel> updateTask(TaskModel task);

  Future<void> deleteTask(String id);

  Future<List<TaskModel>> getTasksByStatus({required bool isCompleted});

  Future<void> clearAllTasks();

  Future<List<TaskModel>> getTasksOrderedByPriority();

  Future<List<TaskModel>> getTasksOrderedByCreationDate();

  Future<List<TaskModel>> getTasksByDueDate(DateTime date);

  Future<List<TaskModel>> getTasksByPriority(TaskPriority priority);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  TaskLocalDataSourceImpl(this._box);

  final Box<TaskModel> _box;

  static const String boxName = 'tasks';

  @override
  Future<List<TaskModel>> getAllTasks() async {
    try {
      return _box.values.toList();
    } catch (e) {
      throw const CacheException(
        message: 'Erro ao carregar tarefas do armazenamento local',
        code: 'LOAD_TASKS_ERROR',
      );
    }
  }

  @override
  Future<TaskModel> getTaskById(String id) async {
    try {
      final task = _box.get(id);
      if (task == null) {
        throw CacheException(
          message: 'Tarefa com ID $id não encontrada',
          code: 'TASK_NOT_FOUND',
        );
      }
      return task;
    } catch (e) {
      if (e is CacheException) {
        rethrow;
      }
      throw CacheException(
        message: 'Erro ao buscar tarefa com ID $id',
        code: 'GET_TASK_ERROR',
      );
    }
  }

  @override
  Future<TaskModel> addTask(TaskModel task) async {
    try {
      await _box.put(task.id, task);
      return task;
    } catch (e) {
      throw const CacheException(
        message: 'Erro ao adicionar tarefa ao armazenamento local',
        code: 'ADD_TASK_ERROR',
      );
    }
  }

  @override
  Future<TaskModel> updateTask(TaskModel task) async {
    try {
      if (!_box.containsKey(task.id)) {
        throw CacheException(
          message: 'Tarefa com ID ${task.id} não encontrada para atualização',
          code: 'TASK_NOT_FOUND',
        );
      }

      await _box.put(task.id, task);
      return task;
    } catch (e) {
      if (e is CacheException) {
        rethrow;
      }
      throw const CacheException(
        message: 'Erro ao atualizar tarefa no armazenamento local',
        code: 'UPDATE_TASK_ERROR',
      );
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    try {
      if (!_box.containsKey(id)) {
        throw CacheException(
          message: 'Tarefa com ID $id não encontrada para exclusão',
          code: 'TASK_NOT_FOUND',
        );
      }

      await _box.delete(id);
    } catch (e) {
      if (e is CacheException) {
        rethrow;
      }
      throw const CacheException(
        message: 'Erro ao deletar tarefa do armazenamento local',
        code: 'DELETE_TASK_ERROR',
      );
    }
  }

  @override
  Future<List<TaskModel>> getTasksByStatus({required bool isCompleted}) async {
    try {
      final allTasks = _box.values.toList();
      return allTasks.where((task) => task.isCompleted == isCompleted).toList();
    } catch (e) {
      throw const CacheException(
        message: 'Erro ao filtrar tarefas por status',
        code: 'FILTER_TASKS_ERROR',
      );
    }
  }

  @override
  Future<void> clearAllTasks() async {
    try {
      await _box.clear();
    } catch (e) {
      throw const CacheException(
        message: 'Erro ao limpar todas as tarefas',
        code: 'CLEAR_TASKS_ERROR',
      );
    }
  }

  @override
  Future<List<TaskModel>> getTasksOrderedByPriority() async {
    try {
      final allTasks = _box.values.toList()
        ..sort((a, b) => b.priority.index.compareTo(a.priority.index));
      return allTasks;
    } catch (e) {
      throw const CacheException(
        message: 'Erro ao ordenar tarefas por prioridade',
        code: 'SORT_TASKS_ERROR',
      );
    }
  }

  @override
  Future<List<TaskModel>> getTasksOrderedByCreationDate() async {
    try {
      final allTasks = _box.values.toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return allTasks;
    } catch (e) {
      throw const CacheException(
        message: 'Erro ao ordenar tarefas por data de criação',
        code: 'SORT_TASKS_ERROR',
      );
    }
  }

  @override
  Future<List<TaskModel>> getTasksByDueDate(DateTime date) async {
    try {
      final allTasks = _box.values.toList();
      return allTasks.where((task) {
        if (task.dueDate == null) {
          return false;
        }
        final dueDate = task.dueDate!;
        return dueDate.year == date.year &&
            dueDate.month == date.month &&
            dueDate.day == date.day;
      }).toList();
    } catch (e) {
      throw const CacheException(
        message: 'Erro ao filtrar tarefas por data de vencimento',
        code: 'FILTER_TASKS_BY_DATE_ERROR',
      );
    }
  }

  @override
  Future<List<TaskModel>> getTasksByPriority(TaskPriority priority) async {
    try {
      final allTasks = _box.values.toList();
      return allTasks
          .where((task) => task.priority.toTaskPriority() == priority)
          .toList();
    } catch (e) {
      throw const CacheException(
        message: 'Erro ao filtrar tarefas por prioridade',
        code: 'FILTER_TASKS_BY_PRIORITY_ERROR',
      );
    }
  }
}
