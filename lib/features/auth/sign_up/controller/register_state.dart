import 'package:laza/features/auth/sign_up/data/model/register_response_model.dart';

sealed class RegisterState {}

class InitialState extends RegisterState {
  InitialState();
}

class Loading extends RegisterState {}

class Success<T> extends RegisterState {
  final RegisterResponseModel response;
  Success(this.response);
}

class Error extends RegisterState {
  final Map<String, List<String>?>? errors;

  Error({required this.errors});
}
