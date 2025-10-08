import 'package:laza/core/networking/api_error_handler.dart';
import 'package:laza/core/networking/api_result.dart';
import 'package:laza/features/auth/login/data/model/login_response.dart';

import '../network/login_service.dart';

class LoginRepository {
  final LoginService loginService;

  const LoginRepository(this.loginService);

  Future<ApiResult<LoginResponse>> login(loginRequest) async {
    try {
      final result = await loginService.login(loginRequest);
      return ApiResult.success(result);
    } catch (error) {
      print(
          'Error ${ApiErrorHandler.handle(error).errorModel.errors!.entries.first}');
      final handler = ApiErrorHandler.handle(error);
      return ApiResult.failure(handler);
    }
  }
}
