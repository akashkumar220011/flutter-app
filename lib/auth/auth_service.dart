import 'package:hive/hive.dart';

class AuthService {
  final usersBox = Hive.box('users');

  bool signup(String email, String password) {
    if (usersBox.containsKey(email)) {
      return false; // user exists
    }
    usersBox.put(email, password);
    return true;
  }

  bool login(String email, String password) {
    if (!usersBox.containsKey(email)) return false;
    return usersBox.get(email) == password;
  }
}

final authService = AuthService();
