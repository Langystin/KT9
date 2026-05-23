import '../../data/repository/user_repository.dart';
import '../entities/user.dart';

class UserUseCase {
  final UserRepository _repository = UserRepository();

  Future<List<User>> getUsers() {
    return _repository.fetchUsers();
  }
}
