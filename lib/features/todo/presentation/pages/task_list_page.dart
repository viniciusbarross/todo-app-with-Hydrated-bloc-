import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/task.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/task_filter_chip.dart';
import '../widgets/task_item_widget.dart';
import 'add_edit_task_page.dart';

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: _isSearching
              ? TextField(
                  controller: _searchController,
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Buscar tarefas...',
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                  style: const TextStyle(color: Colors.white),
                  onChanged: (query) {
                    context
                        .read<TaskBloc>()
                        .add(SearchTasksEvent(query: query));
                  },
                )
              : const Text('Minhas Tarefas'),
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          actions: [
            Tooltip(
              message: _isSearching ? 'Fechar busca' : 'Buscar tarefas',
              child: IconButton(
                icon: Icon(_isSearching ? Icons.close : Icons.search),
                onPressed: () {
                  setState(() {
                    if (_isSearching) {
                      _searchController.clear();
                      context.read<TaskBloc>().add(const ClearFiltersEvent());
                    }
                    _isSearching = !_isSearching;
                  });
                },
              ),
            ),
            Tooltip(
              message: 'Opções de ordenação',
              child: PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert),
                onSelected: (value) {
                  switch (value) {
                    case 'sort_priority':
                      context
                          .read<TaskBloc>()
                          .add(const SortTasksByPriorityEvent());
                      break;
                    case 'sort_date':
                      context
                          .read<TaskBloc>()
                          .add(const SortTasksByCreationDateEvent());
                      break;
                    case 'clear_filters':
                      context.read<TaskBloc>().add(const ClearFiltersEvent());
                      break;
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'sort_priority',
                    child: Row(
                      children: [
                        Icon(Icons.sort),
                        SizedBox(width: 8),
                        Text('Ordenar por Prioridade'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'sort_date',
                    child: Row(
                      children: [
                        Icon(Icons.access_time),
                        SizedBox(width: 8),
                        Text('Ordenar por Data'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'clear_filters',
                    child: Row(
                      children: [
                        Icon(Icons.clear_all),
                        SizedBox(width: 8),
                        Text('Limpar Filtros'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    TaskFilterChip(
                      label: 'Todas',
                      isSelected: false,
                      onTap: () {
                        context.read<TaskBloc>().add(const ClearFiltersEvent());
                      },
                    ),
                    const SizedBox(width: 8),
                    TaskFilterChip(
                      label: 'Pendentes',
                      isSelected: false,
                      onTap: () {
                        context.read<TaskBloc>().add(
                              const FilterTasksByStatusEvent(
                                  isCompleted: false),
                            );
                      },
                    ),
                    const SizedBox(width: 8),
                    TaskFilterChip(
                      label: 'Concluídas',
                      isSelected: false,
                      onTap: () {
                        context.read<TaskBloc>().add(
                              const FilterTasksByStatusEvent(isCompleted: true),
                            );
                      },
                    ),
                    const SizedBox(width: 8),
                    TaskFilterChip(
                      label: 'Hoje',
                      isSelected: false,
                      onTap: () {
                        context
                            .read<TaskBloc>()
                            .add(const GetTasksDueTodayEvent());
                      },
                    ),
                    const SizedBox(width: 8),
                    TaskFilterChip(
                      label: 'Atrasadas',
                      isSelected: false,
                      color: Colors.red,
                      onTap: () {
                        context
                            .read<TaskBloc>()
                            .add(const GetOverdueTasksEvent());
                      },
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: BlocConsumer<TaskBloc, TaskState>(
                listener: (context, state) {
                  if (state is TaskError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.red,
                      ),
                    );
                  } else if (state is TaskOperationSuccess) {
                    if (state.message != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.message!)),
                      );
                    }
                  }
                },
                builder: (context, state) {
                  if (state is TaskLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (state is TaskError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.red.shade300,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Erro ao carregar tarefas',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.message,
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              context
                                  .read<TaskBloc>()
                                  .add(const LoadTasksEvent());
                            },
                            child: const Text('Tentar Novamente'),
                          ),
                        ],
                      ),
                    );
                  } else if (state is TaskLoaded) {
                    final tasks = state.displayTasks;

                    if (tasks.isEmpty) {
                      return EmptyStateWidget(
                        hasFilters: state.hasFilters,
                        onClearFilters: () {
                          context
                              .read<TaskBloc>()
                              .add(const ClearFiltersEvent());
                        },
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        context.read<TaskBloc>().add(const LoadTasksEvent());
                      },
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: TaskItemWidget(
                              task: task,
                              onTap: () => _editTask(context, task),
                              onToggleCompletion: () {
                                context.read<TaskBloc>().add(
                                      ToggleTaskCompletionEvent(id: task.id),
                                    );
                              },
                              onDelete: () => _deleteTask(context, task),
                            ),
                          );
                        },
                      ),
                    );
                  }

                  return const EmptyStateWidget(hasFilters: false);
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _addTask(context),
          icon: const Icon(Icons.add),
          label: const Text('Nova Tarefa'),
        ),
      );

  void _addTask(BuildContext context) {
    final taskBloc = context.read<TaskBloc>();
    Navigator.of(context).push(
      MaterialPageRoute<dynamic>(
        builder: (context) => BlocProvider.value(
          value: taskBloc,
          child: const AddEditTaskPage(),
        ),
      ),
    );
  }

  void _editTask(BuildContext context, TaskEntity task) {
    final taskBloc = context.read<TaskBloc>();
    Navigator.of(context).push(
      MaterialPageRoute<dynamic>(
        builder: (context) => BlocProvider.value(
          value: taskBloc,
          child: AddEditTaskPage(task: task),
        ),
      ),
    );
  }

  void _deleteTask(BuildContext context, TaskEntity task) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar Exclusão'),
        content: Text('Deseja realmente excluir a tarefa "${task.title}"?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<TaskBloc>().add(DeleteTaskEvent(id: task.id));
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }
}
