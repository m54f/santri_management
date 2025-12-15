import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';

part 'auth_provider.g.dart';

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository();
}

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  FutureOr<User?> build() {
    return null;
  }

  Future<void> login(String username, String password) async {
    state = const AsyncValue.loading();
    try {
      final user = await ref.read(authRepositoryProvider).login(username, password);
      if (user != null) {
        state = AsyncValue.data(user);
      } else {
        state = const AsyncValue.error('Invalid credentials', StackTrace.empty);
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  void logout() {
    state = const AsyncValue.data(null);
  }

  Future<bool> changePassword(int userId, String oldPassword, String newPassword) async {
    try {
      return await ref.read(authRepositoryProvider).changePassword(userId, oldPassword, newPassword);
    } catch (e) {
      return false;
    }
  }
}
