part of 'auth_bloc.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    String? errorMessage,
    @Default(ViewState.idle) ViewState viewState,
    LoginResponse? loginResponse,
  }) = _AuthState;
}
