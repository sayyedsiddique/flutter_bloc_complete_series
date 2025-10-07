import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc_complete_series/repository/auth/login_repository.dart';
import 'package:flutter_bloc_complete_series/services/session_manager/session_control.dart';
import 'package:flutter_bloc_complete_series/utils/enums.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginStates> {
  LoginRepository loginRepository = LoginRepository();
  LoginBloc() : super(const LoginStates()) {
    on<EmailChanged>(emailChanged);
    on<PasswordChanged>(passwordChanged);
    on<LoginButtonEvent>(loginButtonEvent);
  }

  FutureOr<void> emailChanged(EmailChanged event, Emitter<LoginStates> emit) {
    // overiding previous value of login email state
    emit(state.copyWith(email: event.email));
  }

  FutureOr<void> passwordChanged(
    PasswordChanged event,
    Emitter<LoginStates> emit,
  ) {
    // overiding previous value of login password state
    emit(state.copyWith(password: event.password));
  }

  FutureOr<void> loginButtonEvent(
    LoginButtonEvent event,
    Emitter<LoginStates> emit,
  ) async {
    Map data = {"email": state.email, "password": state.password};
    //     {
    //     "email": "eve.holt@reqres.in",
    //     "password": "cityslicka"
    // }
    // initial loading
    // initial loading
    emit(state.copyWith(postApiStatus: PostApiStatus.loading));

    try {
      final value = await loginRepository.loginApi(data); // ✅ await here
      print("after login api called $value");

      if (value.error.isNotEmpty) {
        emit(
          state.copyWith(
            error: value.error.toString(),
            postApiStatus: PostApiStatus.error,
          ),
        );
      } else {
        // storing user details
        await SessionControl().saveUserInPreference(value);
        await SessionControl().getUserFromPreference();

        print('Login Successful');
        emit(state.copyWith(postApiStatus: PostApiStatus.success));
      }
    } catch (e) {
      emit(
        state.copyWith(error: e.toString(), postApiStatus: PostApiStatus.error),
      );
    }
  }
}
