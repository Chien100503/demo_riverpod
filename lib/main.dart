import 'package:ependency_injection/code_generation/user_provider.dart';
import 'package:ependency_injection/scoping_provider.dart';
import 'package:ependency_injection/type_provider/change_notifier_provider/demo.dart';
import 'package:ependency_injection/type_provider/notifier_provider/notifier_provider.dart';
import 'package:ependency_injection/type_provider/provider/provider.dart';
import 'package:ependency_injection/type_provider/state_notifier_provider/demo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'code_generation/user_screen.dart';
import 'override_provider.dart';

// ======================================================================
// 1. Tạo Observer theo chuẩn Riverpod 3.0.3
// ======================================================================

/// base class là gì?
///  - Lớp cơ sở (base class) là một lớp mà các lớp khác có thể kế thừa từ nó.
base class LoggerObserver extends ProviderObserver {
  @override

  /// Giải thích
  /// didAddProvider: được gọi khi một provider mới được thêm vào ProviderContainer.
  /// ProviderObserverContext context: cung cấp thông tin về provider được thêm.
  /// Object? value: giá trị hiện tại của provider.
  void didAddProvider(ProviderObserverContext context, Object? value) {
    debugPrint(
      '🟢 Added → ${context.provider.name ?? context.provider.runtimeType}',
    );
  }

  @override
  void didUpdateProvider(ProviderObserverContext context,
      Object? previousValue,
      Object? newValue,) {
    debugPrint(
      'Updated → ${context.provider.name ?? context.provider.runtimeType}',
    );
    debugPrint('old: $previousValue  → new: $newValue');
  }

  @override
  void didDisposeProvider(ProviderObserverContext context) {
    debugPrint(
      'Disposed → ${context.provider.name ?? context.provider.runtimeType}',
    );
  }
}

// ======================================================================
// 2. Provider: có thể đặt tên trực tiếp (vì Riverpod 3 hỗ trợ `name:`)
// ======================================================================
final counterProvider = StateProvider<int>((ref) => 0, name: 'CounterProvider');

// ======================================================================
// 3. Main app với ProviderScope + observer
// ======================================================================
void main() {
  runApp(ProviderScope(observers: [LoggerObserver()], child: const MyApp(1)));
}

// 4. Giao diện demo
// ======================================================================
class MyApp extends ConsumerStatefulWidget {
  const MyApp(this.id, {super.key});

  final int id;

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    final count = ref.watch(counterProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        drawer: Drawer(
          child: Column(
            children: [
              const DrawerHeader(
                child: Center(
                  child: Text(
                    'ProviderObserver Demo',
                    style: TextStyle(fontSize: 24),
                  ),
                ),
              ),
              // ✅ Sử dụng Builder để lấy đúng context có Navigator
              Builder(
                builder: (BuildContext context) {
                  return Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.code),
                        title: const Text('Provider Override Demo'),
                        onTap: () {
                          // Sau đó đợi 1 chút để Drawer đóng hẳn
                          Future.delayed(const Duration(milliseconds: 200), () {
                            Navigator.push(context,
                              MaterialPageRoute(
                                builder: (_) => const HomeScreen(),
                              ),
                            );
                          });
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.code),
                        title: const Text('Scoping Provider Demo'),
                        onTap: () {
                          // Sau đó đợi 1 chút để Drawer đóng hẳn
                          Future.delayed(const Duration(milliseconds: 200), () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const ItemListPage(),
                              ),
                            );
                          });
                        },
                      ),

                      ListTile(
                        leading: const Icon(Icons.code),
                        title: const Text('Scoping Provider Demo'),
                        onTap: () {
                          // Sau đó đợi 1 chút để Drawer đóng hẳn
                          Future.delayed(const Duration(milliseconds: 200), () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                /// widget.id từ MyApp
                                builder: (_) => UserScreen(userId: widget.id),
                              ),
                            );
                          });
                        },
                      ),

                      ListTile(
                        leading: const Icon(Icons.code),
                        title: const Text('Demo Provider Type'),
                        onTap: () {
                          // Sau đó đợi 1 chút để Drawer đóng hẳn
                          Future.delayed(const Duration(milliseconds: 200), () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) => DemoProviderType()
                              ),
                            );
                          });
                        },
                      ),

                      ListTile(
                        leading: const Icon(Icons.code),
                        title: const Text('Demo Notifier Provider Type'),
                        onTap: () {
                          // Sau đó đợi 1 chút để Drawer đóng hẳn
                          Future.delayed(const Duration(milliseconds: 200), () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) => DemoNotifierProvider()
                              ),
                            );
                          });
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.code),
                        title: const Text('Demo State Notifier Provider Type'),
                        onTap: () {
                          // Sau đó đợi 1 chút để Drawer đóng hẳn
                          Future.delayed(const Duration(milliseconds: 200), () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) => DemoStateNotifier()
                              ),
                            );
                          });
                        },
                      ),

                      ListTile(
                        leading: const Icon(Icons.code),
                        title: const Text('Demo State Notifier Provider Type'),
                        onTap: () {
                          // Sau đó đợi 1 chút để Drawer đóng hẳn
                          Future.delayed(const Duration(milliseconds: 200), () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) => DemoChangeNotifierProvider()
                              ),
                            );
                          });
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        appBar: AppBar(
          title: const Text('ProviderObserver Demo'),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Counter Value:', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 10),
              Text(
                '$count',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            ref
                .read(counterProvider.notifier)
                .state++;
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

