import 'package:flutter/material.dart';
import 'package:elementary/elementary.dart';
import '../../domain/entities/user.dart';
import '../view_models/user_list_widget_model.dart';

@immutable
class UserListPage extends ElementaryWidget<UserListWidgetModel> {
  const UserListPage({
    super.key,
    required WidgetModelFactory<UserListWidgetModel> widgetModelFactory,
  }) : super(widgetModelFactory);

  @override
  Widget build(UserListWidgetModel wm) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: ValueListenableBuilder<List<User>>(
        valueListenable: wm.usersState,
        builder: (_, users, __) {
          if (wm.isLoadingState.value) {
            return const Center(child: CircularProgressIndicator());
          }
          if (wm.errorState.value != null) {
            return Center(child: Text('Error: ${wm.errorState.value}'));
          }
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (_, index) => ListTile(
              title: Text(users[index].name),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: wm.loadUsers,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}