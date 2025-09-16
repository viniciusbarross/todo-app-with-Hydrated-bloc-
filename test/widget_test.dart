import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/main.dart';

void main() {
  testWidgets('Todo app smoke test', (tester) async {
    await tester.pumpWidget(const TodoApp());
    expect(find.text('Minhas Tarefas'), findsOneWidget);
    expect(find.text('Nova Tarefa'), findsOneWidget);
  });
}

