import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_template/src/core/extentions/view_state.dart';
import 'package:my_template/src/di/locator.dart';
import 'package:my_template/src/features/auth/data/models/login/login_request.dart';
import 'package:my_template/src/features/auth/data/models/login/login_response.dart';
import 'package:my_template/src/features/auth/domain/usecase/login_use_case.dart';
import 'package:my_template/src/services/user_storage_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase _loginUseCase;
  final UserStorageService _userStorageService;

  AuthBloc(
      {LoginUseCase? loginUseCase,
        UserStorageService? userStorageService,
      })
      : _loginUseCase = loginUseCase ?? locator(),
       _userStorageService = userStorageService ?? locator(),
        super(const _AuthState()) {
    on<_Login>(_onLogin);
  }

  FutureOr<void> _onLogin(
    _Login event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      AuthState(
        viewState: ViewState.processing,
      ),
    );
    await _loginUseCase(event.request).then(
      (value) => value.when(
        failure: (failure) {
          emit(
            AuthState(
              viewState: ViewState.error,
              errorMessage: failure,
            ),
          );
        },
        success: (response) async {
          _userStorageService
            ..saveUserLoggedInEmail(event.request.email)
            ..saveUserLoggedInPassword(event.request.password);

          emit(
            AuthState(
              viewState: ViewState.success,
              loginResponse: response,
            ),
          );
        },
      ),
    );
    emit(
      state.copyWith(
        viewState: ViewState.idle,
      ),
    );
  }
}
