import 'package:laza/core/networking/api_error_handler.dart';
import 'package:laza/core/networking/api_result.dart';
import 'package:laza/features/auth/verify_code/data/model/verify_email_request.dart';
import 'package:laza/features/auth/verify_code/data/network/verify_email_service.dart';

class VerifyEmailRepository {
  final VerifyEmailService verifyEmailService;

  VerifyEmailRepository(this.verifyEmailService);

  Future<ApiResult<String>> verifyEmail(VerifyEmailRequest emailRequest) async {
    try {
      final response = await verifyEmailService.verifyEmail(emailRequest);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<String>> resendOtp(emailRequest) async {
    try {
      final response = await verifyEmailService.resendOtp(emailRequest);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
