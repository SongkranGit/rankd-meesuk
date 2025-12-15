
import 'package:get_storage/get_storage.dart';

import '../models/auth.dart';

abstract class IAuthRepository {
  Auth? getAuth();
  Future<void> save(Auth auth) async {
    await Future.value();
  }

  Future<void> delete() async {
    await Future.value();
  }
}

class AuthRepository implements IAuthRepository {
  final box = GetStorage();

  @override
  Future<void> save(Auth auth) async {
    await box.write("auth", auth.toJson());
  }

  @override
  Auth? getAuth() {
    final auth = box.read('auth');
    if (auth != null) {
      return Auth.fromJson(auth);
    }
    return null;
  }

  @override
  Future<void> delete() async {
    box.remove('auth');
  }
}
