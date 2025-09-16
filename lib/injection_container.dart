import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'features/todo/data/datasources/task_local_data_source.dart';
import 'features/todo/data/models/task_model.dart';
import 'features/todo/data/repositories/task_repository_impl.dart';
import 'features/todo/domain/repositories/task_repository.dart';
import 'features/todo/domain/usecases/add_task.dart';
import 'features/todo/domain/usecases/delete_task.dart';
import 'features/todo/domain/usecases/get_all_tasks.dart';
import 'features/todo/domain/usecases/get_tasks_by_status.dart';
import 'features/todo/domain/usecases/toggle_task_completion.dart';
import 'features/todo/domain/usecases/update_task.dart';
import 'features/todo/presentation/bloc/task_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> initializeDependencies() async {
  await Hive.initFlutter();

  // Registra os adaptadores do Hive
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(TaskModelAdapter());
  }
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(TaskPriorityHiveAdapter());
  }

  // Abre a box do Hive para tarefas
  final taskBox =
      await Hive.openBox<TaskModel>(TaskLocalDataSourceImpl.boxName);

  // Registra as dependências
  _registerDataSources(taskBox);
  _registerRepositories();
  _registerUseCases();
  _registerBlocs();
}

void _registerDataSources(Box<TaskModel> taskBox) {
  sl.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(taskBox),
  );
}

void _registerRepositories() {
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(
      localDataSource: sl<TaskLocalDataSource>(),
    ),
  );
}

void _registerUseCases() {
  sl
    ..registerLazySingleton(() => GetAllTasks(sl<TaskRepository>()))
    ..registerLazySingleton(() => AddTask(sl<TaskRepository>()))
    ..registerLazySingleton(() => UpdateTask(sl<TaskRepository>()))
    ..registerLazySingleton(() => DeleteTask(sl<TaskRepository>()))
    ..registerLazySingleton(() => ToggleTaskCompletion(sl<TaskRepository>()))
    ..registerLazySingleton(() => GetTasksByStatus(sl<TaskRepository>()));
}

void _registerBlocs() {
  sl.registerFactory(
    () => TaskBloc(
      getAllTasks: sl<GetAllTasks>(),
      addTask: sl<AddTask>(),
      updateTask: sl<UpdateTask>(),
      deleteTask: sl<DeleteTask>(),
      toggleTaskCompletion: sl<ToggleTaskCompletion>(),
      getTasksByStatus: sl<GetTasksByStatus>(),
    ),
  );
}

Future<void> resetDependencies() async {
  await sl.reset();
}
