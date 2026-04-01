// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import 'package:the_project/features/login/domain/repositories/auth_repository.dart';

// import 'package:the_project/features/login/data/auth_repository_impl.dart';

// final authRepositoryProvider = Provider<AuthRepository>((ref) {
//   return AuthRepositoryImpl();
// });

// final loginControllerProvider =
//     StateNotifierProvider<LoginNotifier, AsyncValue<void>>((ref) {
//       return LoginNotifier(ref.watch(authRepositoryProvider));
//     });

// class LoginNotifier extends StateNotifier<AsyncValue<void>> {
//   final AuthRepository _repository;
//   LoginNotifier(this._repository) : super(const AsyncValue.data(null));

//   Future<void> login(String email, String password) async {
//     state = const AsyncValue.loading();
//     try {
//       await _repository.login(email, password);
//       state = const AsyncValue.data(null);
//     } catch (e, stack) {
//       state = AsyncValue.error(e, stack);
//     }
//   }
// }
