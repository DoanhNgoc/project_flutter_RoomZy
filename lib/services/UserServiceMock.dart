import 'package:project_thue_phong_tro/models/Users.dart';

class UserServiceMock {
  Future<Users?> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    // fake data
    List<Users> users = [
      Users(
        userId: '1',
        name: 'Ngoc Doanh',
        dob: DateTime(2003, 1, 1),
        roleId: 'owner',
        email: 'admin@gmail.com',
        password: '123456',
        phone: '0123456789',
      ),
      Users(
        userId: '2',
        name: 'User thường',
        dob: DateTime(2000, 5, 10),
        roleId: 'user',
        email: 'user@gmail.com',
        password: '123456',
        phone: '0987654321',
      ),
    ];

    try {
      return users.firstWhere(
        (user) => user.email == email && user.password == password,
      );
    } catch (e) {
      return null;
    }
  }
}
