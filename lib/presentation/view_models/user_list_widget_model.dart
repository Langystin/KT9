import 'package:flutter/material.dart';
import 'package:elementary/elementary.dart';
import '../../domain/entities/user.dart';
import '../../domain/use_case/get_users.dart';
import '../pages/user_list_model.dart';
import '../pages/user_list_page.dart';


class UserListWidgetModel extends WidgetModel<UserListPage, UserListModel> {
  final GetUsers _getUsers;

  final ValueNotifier<bool> isLoadingState = ValueNotifier(false);
  final ValueNotifier<String?> errorState = ValueNotifier(null);
  final ValueNotifier<List<User>> usersState = ValueNotifier([]);

  UserListWidgetModel({
    required GetUsers getUsers,
    required UserListModel model,
  })  : _getUsers = getUsers,
        super(model);

  Future<void> loadUsers() async {
    isLoadingState.value = true;
    errorState.value = null;
    
    try {
      final users = await _getUsers.execute();
      usersState.value = users;
    } catch (e) {
      errorState.value = e.toString();
    } finally {
      isLoadingState.value = false;
    }
  }
}

UserListWidgetModel defaultUserListWidgetModelFactory(BuildContext context) {
  final getUsers = GetUsers();
  final model = UserListModel();
  return UserListWidgetModel(
    getUsers: getUsers,
    model: model,
  );
}