import 'package:laza/core/networking/api_error_handler.dart';
import 'package:laza/core/networking/api_result.dart';
import 'package:laza/features/auth/sign_up/data/model/register_response_model.dart';
import 'package:laza/features/auth/sign_up/data/network/register_service.dart';

class RegisterRepository {
  final RegisterService registerService;

  const RegisterRepository(this.registerService);

  Future<ApiResult<RegisterResponseModel>> register(
      registerRequestModel) async {
    try {
      final result = await registerService.register(registerRequestModel);
      return ApiResult.success(result);
    } catch (error) {
      final handler = ApiErrorHandler.handle(error);
      return ApiResult.failure(handler);
    }
  }
}
