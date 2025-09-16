import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/task.dart';

class TaskItemWidget extends StatelessWidget {
  const TaskItemWidget({
    required this.task,
    required this.onTap,
    required this.onToggleCompletion,
    required this.onDelete,
    super.key,
  });

  final TaskEntity task;

  final VoidCallback onTap;

  final VoidCallback onToggleCompletion;

  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
        elevation: task.isCompleted ? 1 : 3,
        shadowColor: task.isCompleted
            ? Colors.grey.withAlpha((0.2 * 255).round())
            : colorScheme.primary.withAlpha((0.1 * 255).round()),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: task.isCompleted
                ? Colors.grey.shade200
                : colorScheme.primary.withAlpha((0.1 * 255).round()),
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: task.isCompleted
                  ? LinearGradient(
                      colors: [
                        Colors.grey.shade50,
                        Colors.grey.shade100.withAlpha((0.3 * 255).round()),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : LinearGradient(
                      colors: [
                        Colors.white,
                        colorScheme.primary.withAlpha((0.02 * 255).round()),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Tooltip(
                        message: task.isCompleted
                            ? 'Marcar como pendente'
                            : 'Marcar como concluída',
                        child: InkWell(
                          onTap: onToggleCompletion,
                          borderRadius: BorderRadius.circular(20),
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: task.isCompleted
                                      ? colorScheme.primary
                                      : Colors.grey.shade400,
                                  width: 2,
                                ),
                                color: task.isCompleted
                                    ? colorScheme.primary
                                    : Colors.transparent,
                              ),
                              child: task.isCompleted
                                  ? Icon(
                                      Icons.check,
                                      size: 16,
                                      color: colorScheme.onPrimary,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          task.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            decoration: task.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                            color:
                                task.isCompleted ? Colors.grey.shade600 : null,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Color(task.priority.colorValue)
                              .withAlpha((0.1 * 255).round()),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Color(task.priority.colorValue)
                                .withAlpha((0.3 * 255).round()),
                          ),
                        ),
                        child: Text(
                          task.priority.displayName,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: Color(task.priority.colorValue),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Tooltip(
                        message: 'Mais opções',
                        child: PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert, size: 20),
                          onSelected: (value) {
                            switch (value) {
                              case 'edit':
                                onTap();
                                break;
                              case 'toggle':
                                onToggleCompletion();
                                break;
                              case 'delete':
                                onDelete();
                                break;
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'edit',
                              child: Row(
                                children: [
                                  Icon(Icons.edit, size: 18),
                                  SizedBox(width: 8),
                                  Text('Editar'),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'toggle',
                              child: Row(
                                children: [
                                  Icon(
                                    task.isCompleted
                                        ? Icons.undo
                                        : Icons.check_circle,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(task.isCompleted
                                      ? 'Marcar Pendente'
                                      : 'Marcar Concluída'),
                                ],
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Row(
                                children: [
                                  Icon(Icons.delete,
                                      size: 18, color: Colors.red),
                                  SizedBox(width: 8),
                                  Text('Excluir',
                                      style: TextStyle(color: Colors.red)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // Descrição (se houver)
                  if (task.description.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      task.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: task.isCompleted
                            ? Colors.grey.shade600
                            : Colors.grey.shade700,
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],

                  // Informações adicionais
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Criada em ${DateFormat('dd/MM/yyyy').format(task.createdAt)}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),

                      // Data de vencimento (se houver)
                      if (task.dueDate != null) ...[
                        const SizedBox(width: 16),
                        Icon(
                          Icons.event,
                          size: 16,
                          color: task.isOverdue
                              ? Colors.red
                              : task.isDueToday
                                  ? Colors.orange
                                  : Colors.grey.shade600,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Vence em ${DateFormat('dd/MM/yyyy').format(task.dueDate!)}',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: task.isOverdue
                                ? Colors.red
                                : task.isDueToday
                                    ? Colors.orange
                                    : Colors.grey.shade600,
                            fontWeight: task.isOverdue || task.isDueToday
                                ? FontWeight.w600
                                : null,
                          ),
                        ),
                      ],

                      const Spacer(),

                      // Status de conclusão
                      if (task.isCompleted && task.completedAt != null)
                        Text(
                          'Concluída em ${DateFormat('dd/MM/yyyy').format(task.completedAt!)}',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: Colors.green.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                    ],
                  ),

                  // Indicadores visuais
                  if (task.isOverdue && !task.isCompleted) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.red.shade50,
                            Colors.red.shade100.withAlpha((0.3 * 255).round()),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.red.shade200,
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.shade100
                                .withAlpha((0.3 * 255).round()),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.red.shade600,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.schedule,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Tarefa Atrasada',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: Colors.red.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else if (task.isDueToday && !task.isCompleted) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.amber.shade50,
                            Colors.amber.shade100
                                .withAlpha((0.3 * 255).round()),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.amber.shade300,
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.amber.shade100
                                .withAlpha((0.4 * 255).round()),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.amber.shade600,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.today,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Vence Hoje',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: Colors.amber.shade800,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ));
  }
}
