import 'package:bloc/bloc.dart';
import 'package:final_project/features/auth/data/model/login_model.dart';
import 'package:final_project/features/auth/data/model/sign_up_model.dart';
import 'package:final_project/features/auth/data/repo/auth_repo.dart';
import 'package:final_project/features/auth/data/repo/auth_repo_impl.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  // Cubit for handling authentication with login and signup methods.
  // Requires an AuthRepo to perform the actual authentication logic.

  final AuthRepo _authRepo = AuthRepoImpl();

  Future<void> signUp({required SignUpModel model}) async {
    emit(AuthLoading());
    try {
      final result = await _authRepo.signUp(model: model);
      if (result) {
        emit(AuthSuccess(status: true));
      } else {
        emit(AuthFalier(message: "This account already exists"));
      }
    } catch (e) {
      emit(AuthFalier(message: "Failed to sign up"));
    }
  }

  Future<void> login({required LoginModel model}) async {
    emit(AuthLoading());
    try {
      final bool result = await _authRepo.login(model: model);
      if (result) {
        emit(AuthSuccess(status: true));
      } else {
        emit(AuthFalier(message: "Invalid email or password"));
      }
    } catch (e) {
      emit(AuthFalier(message: e.toString()));
    }
  }
}
