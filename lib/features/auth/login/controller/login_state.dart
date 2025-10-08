import '../data/model/login_response.dart';

sealed class LoginState {}

class InitialState extends LoginState {
  InitialState();
}

class Loading extends LoginState {}

class Success<T> extends LoginState {
  final LoginResponse response;
  Success(this.response);
}

class Error extends LoginState {
  final Map<String, List<String>?>? errors;

  Error({required this.errors});
}
