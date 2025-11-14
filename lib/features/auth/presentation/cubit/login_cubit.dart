import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taptaptest/core/storage/app_storage.dart';
import 'package:taptaptest/main.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  Future<void> login(String email, String password) async {
    emit(state.copyWith(status: LoginStatus.loading));

    try {
      await Future.delayed(const Duration(milliseconds: 500));
      if (email == 'admin' && password == 'admin') {
        await AppStorage.setLoggedIn(true);
        authNotifier.value = true;
        emit(state.copyWith(status: LoginStatus.success));
      } else {
        emit(state.copyWith(
          status: LoginStatus.failure,
          error: 'Invalid credentials. Use "admin" and "admin".',
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        status: LoginStatus.failure,
        error: 'An unexpected error occurred.',
      ));
    }
  }
}