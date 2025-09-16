import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/task.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';

/// A page for adding a new task or editing an existing one.
class AddEditTaskPage extends StatefulWidget {
  /// Creates an [AddEditTaskPage].
  const AddEditTaskPage({
    super.key,
    this.task,
  });

  /// The task to be edited. If null, a new task will be created.
  final TaskEntity? task;

  @override
  State<AddEditTaskPage> createState() => _AddEditTaskPageState();
}

class _AddEditTaskPageState extends State<AddEditTaskPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  TaskPriority _selectedPriority = TaskPriority.medium;
  DateTime? _selectedDueDate;
  bool _isLoading = false;

  /// Returns `true` if the page is in edit mode.
  bool get isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      _initializeWithTask(widget.task!);
    }
  }

  void _initializeWithTask(TaskEntity task) {
    _titleController.text = task.title;
    _descriptionController.text = task.description;
    _selectedPriority = task.priority;
    _selectedDueDate = task.dueDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Tarefa' : 'Nova Tarefa'),
        backgroundColor: isEditing
            ? Color(widget.task!.priority.colorValue).withAlpha(150)
            : colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: [
          if (isEditing)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: _deleteTask,
            ),
        ],
      ),
      body: BlocListener<TaskBloc, TaskState>(
        listener: (context, state) {
          if (!mounted) {
            return;
          }
          if (state is TaskOperationSuccess) {
            Navigator.of(context).pop();
          } else if (state is TaskError) {
            setState(() {
              _isLoading = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Título *',
                    hintText: 'Digite o título da tarefa',
                    prefixIcon: Icon(Icons.title),
                  ),
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'O título é obrigatório';
                    }
                    if (value.trim().length > 100) {
                      return 'O título deve ter no máximo 100 caracteres';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Campo de descrição
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Descrição',
                    hintText: 'Digite uma descrição detalhada (opcional)',
                    prefixIcon: Icon(Icons.description),
                  ),
                  maxLines: 4,
                  textInputAction: TextInputAction.newline,
                  validator: (value) {
                    if (value != null && value.trim().length > 500) {
                      return 'A descrição deve ter no máximo 500 caracteres';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 24),

                // Seleção de prioridade
                Text(
                  'Prioridade',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: TaskPriority.values.map((priority) {
                    final isSelected = _selectedPriority == priority;
                    return FilterChip(
                      label: Text(priority.displayName),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _selectedPriority = priority;
                          });
                        }
                      },
                      selectedColor: Color(priority.colorValue)
                          .withAlpha((0.2 * 255).round()),
                      checkmarkColor: Color(priority.colorValue),
                      side: BorderSide(
                        color: Color(priority.colorValue)
                            .withAlpha((0.2 * 255).round()),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 24),

                Text(
                  'Data de Vencimento',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: _selectDueDate,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                      color: theme.inputDecorationTheme.fillColor,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _selectedDueDate != null
                                ? DateFormat('dd/MM/yyyy')
                                    .format(_selectedDueDate!)
                                : 'Selecionar data (opcional)',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: _selectedDueDate != null
                                  ? null
                                  : Colors.grey.shade600,
                            ),
                          ),
                        ),
                        if (_selectedDueDate != null)
                          IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _selectedDueDate = null;
                              });
                            },
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Botões de ação
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _isLoading
                            ? null
                            : () {
                                Navigator.of(context).pop();
                              },
                        child: const Text('Cancelar'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _saveTask,
                        child: _isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(isEditing ? 'Atualizar' : 'Criar'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Informações adicionais para edição
                if (isEditing) ...[
                  const Divider(),
                  const SizedBox(height: 16),
                  _buildTaskInfo(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTaskInfo() {
    final task = widget.task!;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Informações da Tarefa',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        _buildInfoRow(
          icon: Icons.access_time,
          label: 'Criada em',
          value: DateFormat('dd/MM/yyyy HH:mm').format(task.createdAt),
        ),
        if (task.isCompleted && task.completedAt != null)
          _buildInfoRow(
            icon: Icons.check_circle,
            label: 'Concluída em',
            value: DateFormat('dd/MM/yyyy HH:mm').format(task.completedAt!),
            color: Colors.green,
          ),
        _buildInfoRow(
          icon: Icons.info,
          label: 'Status',
          value: task.isCompleted ? 'Concluída' : 'Pendente',
          color: task.isCompleted ? Colors.green : Colors.orange,
        ),
      ],
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    Color? color,
  }) {
    final theme = Theme.of(context);
    final textColor = color ?? Colors.grey.shade700;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 16, color: textColor),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _selectDueDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );

    if (selectedDate != null) {
      setState(() {
        _selectedDueDate = selectedDate;
      });
    }
  }

  void _saveTask() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    if (isEditing) {
      context.read<TaskBloc>().add(
            UpdateTaskEvent(
              id: widget.task!.id,
              title: _titleController.text.trim(),
              description: _descriptionController.text.trim(),
              priority: _selectedPriority,
              dueDate: _selectedDueDate,
            ),
          );
    } else {
      context.read<TaskBloc>().add(
            AddTaskEvent(
              title: _titleController.text.trim(),
              description: _descriptionController.text.trim(),
              priority: _selectedPriority,
              dueDate: _selectedDueDate,
            ),
          );
    }
  }

  void _deleteTask() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar Exclusão'),
        content: Text(
          'Deseja realmente excluir a tarefa "${widget.task!.title}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('Excluir'),
          ),
        ],
      ),
    ).then((_) {
      if (!mounted) {
        return;
      }

      // Pop the AddEditTaskPage after the dialog is handled and task is deleted.
      if (context.read<TaskBloc>().state is TaskOperationSuccess) {
        Navigator.of(context).pop();
      }
    });
  }
}
