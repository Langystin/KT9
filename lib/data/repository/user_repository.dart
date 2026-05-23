import '../../domain/entities/user.dart';

class UserRepository {
  Future<List<User>> fetchUsers() async {
    await Future.delayed(const Duration(seconds: 2)); // имитация сети
    return [
      User(id: 1, name: 'Иван', email: 'ivan@mail.com'),
      User(id: 1, name: 'Колян', email: 'kolyan@mail.com'),
    ];
  }
}
