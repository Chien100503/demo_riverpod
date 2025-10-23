import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter/material.dart';


/// Mục đích tạo Provider này: counterProvider lưu trữ giá trị đếm,
/// nó có state riêng và có thể thay đổi được.
/// int là kiểu dữ liệu của state.
/// ref: tham chiếu đến ProviderContainer để truy cập các provider khác nếu cần.
final counterProvider = StateProvider<int>((ref) {
  return 0;
});


/// doubledCounterProvider lấy giá trị từ counterProvider và nhân đôi nó lên,
/// nó không chưa state riêng - chỉ phụ thuộc vào provider khác.
final doubledCounterProvider = Provider<int>((ref) {
  final count = ref.watch(counterProvider);
  return count * 2;
});

class DemoProviderType extends ConsumerWidget {
  const DemoProviderType({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(counterProvider, (prev, next) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Counter changed from $prev to $next'),
          duration: Duration(microseconds: 50),
        ),
      );
    });
    final counter = ref.watch(counterProvider);
    final doubleCount = ref.watch(doubledCounterProvider);

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Counter: $counter'),
            Text('Doubled Counter: $doubleCount'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                /// .notifier: Truy cập vào StateController<int> để thay đổi state
                ref.read(counterProvider.notifier).state++;
              },
              child: const Text('Increment Counter'),
            ),
            ElevatedButton(
              onPressed: () {
                ref.read(counterProvider.notifier).state = 0;
              },
              child: const Text('Reset Counter'),
            ),
          ],
        ),
      ),
    );
  }
}
