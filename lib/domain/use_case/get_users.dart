import '../entities/user.dart';

class GetUsers {
  Future<List<User>> execute() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      User(id: 1, name: 'Иван Иванов', email: 'ivan@mail.com'),
      User(id: 2, name: 'Пётр Петров', email: 'petr@mail.com'),
    ];
  }
}
