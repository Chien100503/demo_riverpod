import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class Todo {
  Todo({required this.id, required this.description, required this.completed});

  String id;
  String description;
  bool completed;
}

final todoListProvider = ChangeNotifierProvider<TodoList>((ref) => TodoList());

class TodoList extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  void addTodo(Todo todo) {
    _todos.add(todo);
    notifyListeners();
  }

  void removeTodoById(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }
}

class DemoChangeNotifierProvider extends ConsumerWidget {
  const DemoChangeNotifierProvider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// vì sao lại .todos  ?
    /// bởi vì ref.watch(todoListProvider) trả về 1 instance của TodoList
    /// và instance này có thuộc tính todos
    final todos = ref.watch(todoListProvider).todos;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final todo = Todo(
            id: DateTime.now().toString(),
            description: 'Todo ${todos.length + 1}',
            completed: false,
          );
          ref.read(todoListProvider).addTodo(todo);
        },
      ),
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (_, index) {
          final todo = todos[index];
          return ListTile(
            title: Text(todo.description),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                ref.read(todoListProvider).removeTodoById(todo.id);
              },
            ),
          );
        },
      ),
    );
  }
}
