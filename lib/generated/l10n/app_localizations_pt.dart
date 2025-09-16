// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Lista de Tarefas';

  @override
  String get myTasks => 'Minhas Tarefas';

  @override
  String get newTask => 'Nova Tarefa';

  @override
  String get addTask => 'Adicionar Tarefa';

  @override
  String get editTask => 'Editar Tarefa';

  @override
  String get title => 'Título';

  @override
  String get titleRequired => 'O título é obrigatório';

  @override
  String get titleMaxLength => 'O título deve ter no máximo 100 caracteres';

  @override
  String get description => 'Descrição';

  @override
  String get descriptionHint => 'Digite uma descrição detalhada (opcional)';

  @override
  String get descriptionMaxLength =>
      'A descrição deve ter no máximo 500 caracteres';

  @override
  String get priority => 'Prioridade';

  @override
  String get priorityLow => 'Baixa';

  @override
  String get priorityMedium => 'Média';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get priorityCritical => 'Crítica';

  @override
  String get dueDate => 'Data de Vencimento';

  @override
  String get selectDate => 'Selecionar data (opcional)';

  @override
  String get cancel => 'Cancelar';

  @override
  String get create => 'Criar';

  @override
  String get update => 'Atualizar';

  @override
  String get delete => 'Excluir';

  @override
  String get edit => 'Editar';

  @override
  String get markCompleted => 'Marcar Concluída';

  @override
  String get markPending => 'Marcar Pendente';

  @override
  String get confirmDelete => 'Confirmar Exclusão';

  @override
  String confirmDeleteMessage(String taskTitle) {
    return 'Deseja realmente excluir a tarefa \"$taskTitle\"?';
  }

  @override
  String get taskAddedSuccess => 'Tarefa adicionada com sucesso';

  @override
  String get taskUpdatedSuccess => 'Tarefa atualizada com sucesso';

  @override
  String get taskDeletedSuccess => 'Tarefa removida com sucesso';

  @override
  String get taskMarkedCompleted => 'Tarefa marcada como concluída';

  @override
  String get taskMarkedPending => 'Tarefa marcada como pendente';

  @override
  String get searchTasks => 'Buscar tarefas...';

  @override
  String get sortByPriority => 'Ordenar por Prioridade';

  @override
  String get sortByDate => 'Ordenar por Data';

  @override
  String get clearFilters => 'Limpar Filtros';

  @override
  String get all => 'Todas';

  @override
  String get pending => 'Pendentes';

  @override
  String get completed => 'Concluídas';

  @override
  String get today => 'Hoje';

  @override
  String get overdue => 'Atrasadas';

  @override
  String get noTasksFound => 'Nenhuma tarefa encontrada';

  @override
  String get noTasksYet => 'Nenhuma tarefa ainda';

  @override
  String get noTasksFoundDescription =>
      'Não encontramos tarefas que correspondam aos filtros aplicados. Tente ajustar os filtros ou limpar todos.';

  @override
  String get noTasksYetDescription =>
      'Comece criando sua primeira tarefa! Toque no botão \"Nova Tarefa\" para começar a organizar suas atividades.';

  @override
  String get tip => 'Dica: Use o botão + para criar sua primeira tarefa';

  @override
  String createdOn(String date) {
    return 'Criada em $date';
  }

  @override
  String dueOn(String date) {
    return 'Vence em $date';
  }

  @override
  String completedOn(String date) {
    return 'Concluída em $date';
  }

  @override
  String get overdueTask => 'Tarefa Atrasada';

  @override
  String get dueToday => 'Vence Hoje';

  @override
  String get taskInformation => 'Informações da Tarefa';

  @override
  String get status => 'Status';

  @override
  String get errorLoadingTasks => 'Erro ao carregar tarefas';

  @override
  String get tryAgain => 'Tentar Novamente';
}
