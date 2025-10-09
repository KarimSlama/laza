import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/features/auth/login/data/model/login_request.dart';
import 'package:laza/features/auth/login/data/repository/login_repository.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/helper/share_preference.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepository loginRepository;
  LoginCubit(this.loginRepository) : super(InitialState());

  void login(email, password) async {
    emit(Loading());
    final result = await loginRepository
        .login(LoginRequest(email: email, password: password));
    result.when(
      success: (response) {
        SharedPreference.setSecureString(
            Constants.userKey, response.accessToken);
        SharedPreference.getSecureString(Constants.userKey);
        emit(Success(response));
      },
      failure: (errorHandler) =>
          emit(Error(errors: errorHandler.errorModel.errors)),
    );
  }
}
