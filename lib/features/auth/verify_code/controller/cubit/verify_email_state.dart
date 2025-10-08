sealed class VerifyEmailState {}

class InitialState extends VerifyEmailState {
  InitialState();
}

class Loading extends VerifyEmailState {}

class Success<T> extends VerifyEmailState {
  final String response;
  Success(this.response);
}

class Error extends VerifyEmailState {
  final Map<String, List<String>?>? errors;

  Error({required this.errors});
}


class ResendCodeLoading extends VerifyEmailState {}

class ResendCodeSuccess extends VerifyEmailState {
  final String message;
  ResendCodeSuccess(this.message);
}

class ResendCodeError extends VerifyEmailState {
  final Map<String, List<String>?>? errors;
  ResendCodeError({required this.errors});
}