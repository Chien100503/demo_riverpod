import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. Khai báo provider có dependencies để cho phép scoping
/// vì sao lại cần dependencies ở đây?
/// Trong Riverpod 3.0, việc khai báo dependencies giúp provider biết được
/// những provider nào nó phụ thuộc vào. Điều này rất quan trọng trong việc
/// quản lý scope (phạm vi) của provider. Khi một provider được override trong một phạm vi cụ thể,
/// các provider phụ thuộc vào nó cũng sẽ tự động nhận giá trị mới trong phạm vi đó.
///
/// Nếu không khai báo dependencies, provider sẽ không thể nhận biết được các thay đổi từ các provider khác,
/// dẫn đến việc không thể scoping đúng cách.
///
/// dependencies: const []: Mảng rỗng biểu thị rằng provider này không có phụ thuộc mặc định.
/// (ref) => null: Hàm trả về giá trị mặc định của provider, trong trường hợp này là null.
///
/// nếu dependencies không được khai báo, currentItemProvider sẽ không biết
/// rằng nó phụ thuộc vào currentItemIdProvider, dẫn đến việc không thể scoping đúng cách.
final currentItemIdProvider = Provider<String?>(
  dependencies: const [],
  (ref) => null,
);


/// Giải thích
/// - FutureProvider<Item?>: Tạo một provider bất đồng bộ trả về kiểu Item hoặc null.
/// - dependencies: Khai báo phụ thuộc của provider này.
/// - (ref) async { ... }: Hàm bất đồng bộ để lấy dữ liệu dựa trên giá trị từ currentItemIdProvider.
/// - ref.watch(currentItemIdProvider): Lấy giá trị hiện tại của currentItemIdProvider.
/// - Nếu id là null, trả về null.
/// - Nếu id không null, gọi hàm fetchItem để lấy dữ liệu Item từ API hoặc database.
final currentItemProvider = FutureProvider<Item?>(
  // dependencies: Khai báo phụ thuộc currentItemProvider vào currentItemIdProvider
  dependencies: [currentItemIdProvider],
  (ref) async {
    final id = ref.watch(currentItemIdProvider);
    if (id == null) return null;
    // Giả sử fetchItem là hàm fetch từ API/database
    return fetchItem(id: id);
  },
);

// 2️⃣ Widget màn hình list
class ItemListPage extends ConsumerWidget {
  const ItemListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Ví dụ list id
    final items = ['1', '2', '3', "4", "5", '6', '7', '8', '9', '10'];
    return Scaffold(
      appBar: AppBar(title: const Text('Items')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final id = items[index];
          return ListTile(
            title: Text('Item $id'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProviderScope(
                    overrides: [currentItemIdProvider.overrideWithValue(id)],
                    child: const ItemDetailPage(),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// 3️⃣ Widget màn hình chi tiết
class ItemDetailPage extends ConsumerWidget {
  const ItemDetailPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncItem = ref.watch(currentItemProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: asyncItem.when(
        data: (item) => item == null
            ? const Text('No item')
            : Text('Item ${item.id} details'),
        loading: () => const CircularProgressIndicator(backgroundColor: Colors.yellow,),
        error: (err, _) => Text('Error: $err'),
      ),
    );
  }
}

// Giả sử class Item và hàm fetchItem
class Item {
  final String id;

  Item(this.id);
}

Future<Item> fetchItem({required String id}) async {
  await Future.delayed(const Duration(seconds: 1));
  return Item(id);
}
