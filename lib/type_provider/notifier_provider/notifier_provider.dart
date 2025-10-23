import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

@immutable
class Todo {
  final String id;
  final String title;
  final bool completed;

  const Todo({required this.id, required this.title, this.completed = false});

  Todo copyWith({String? id, String? title, bool? completed}) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
    );
  }
}

/// Khởi tạo provider
///
/// Mục đích: Cung cấp TodoNotifier và quản lý danh sách Todo dưới dạng List<Todo>.
/// NotifierProvider là loại provider dùng để tạo Notifier.
///
/// NotifierProvider<TodoNotifier, List<Todo>>:
/// - TodoNotifier: là lớp Notifier sẽ được sử dụng để quản lý trạng thái.
/// - List<Todo>: là kiểu dữ liệu của trạng thái mà Notifier quản lý.
/// TodoNotifier.new: truyền constructor của TodoNotifier để Riverpod có thể khởi tạo nó khi cần.
final todoProvider = NotifierProvider<TodoNotifier, List<Todo>>(
  TodoNotifier.new,
);

/// Mục đích tạo một Notifier để quản lý danh sách Todo.
///
/// Notifier là nơi chưa logic để thay đổi trạng thái (state).
///
/// List<Todo> là kiểu dữ liệu của state mà Notifier quản lý.
class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return [];
  }

  void addTodo(String title) {
    final newTodo = Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
    );
    state = [...state, newTodo];
  }

  void removeTodo(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }

  /// vì sao lại dùng copyWith ở đây?
  /// - copyWith là một phương thức tiện lợi để tạo ra một bản sao của một đối tượng với một số thuộc tính được thay đổi.
  /// - Trong trường hợp này, khi bạn muốn thay đổi trạng thái 'completed' của một Todo,
  ///   bạn không thể thay đổi trực tiếp thuộc tính của đối tượng Todo vì nó là immutable (bất biến).
  /// - Thay vào đó, bạn sử dụng copyWith để tạo ra một bản sao mới của Todo với trạng thái 'completed' được đảo ngược.
  void toggleTodo(String id) {
    state = state.map((todo) {
      if (todo.id == id) {
        return todo.copyWith(completed: !todo.completed);
      }
      return todo;
    }).toList();
  }
}

class DemoNotifierProvider extends ConsumerWidget {
  const DemoNotifierProvider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();
    final todos = ref.watch(todoProvider);

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: 'Enter new todo...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      ref.read(todoProvider.notifier).addTodo(controller.text);
                      controller.clear();
                    }
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return ListTile(
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      decoration: todo.completed
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  trailing: Wrap(
                    children: [
                      IconButton(
                        icon: Icon(
                          todo.completed
                              ? Icons.check_box
                              : Icons.check_box_outline_blank,
                        ),
                        onPressed: () {
                          ref.read(todoProvider.notifier).toggleTodo(todo.id);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          ref.read(todoProvider.notifier).removeTodo(todo.id);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
