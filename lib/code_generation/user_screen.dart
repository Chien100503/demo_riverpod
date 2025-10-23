// user_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'user_provider.dart';

class UserScreen extends ConsumerWidget {
  final int userId;
  const UserScreen({ required this.userId, super.key });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(fetchUserProvider(userId));

    return userAsync.when(
      data: (user) => Scaffold(
          appBar: AppBar(),
          body: Column(
            children: [
              Text('Hello ${user.name}'),
              Text('Hello ${user.email}'),
              Text('Hello ${user.id}'),
            ],
          )),
      loading: () => CircularProgressIndicator(),
      error: (err, stack) => Text('Error: $err'),
    );
  }
}

final fetchUserProvider = FutureProvider.family<User, int>((ref, userId) async {
  final json = await UserApi.getUser(userId);
  return User.fromJson(json);
});
