import 'package:dio/dio.dart';
import 'package:laza/core/networking/api_constants.dart';
import 'package:laza/features/auth/auth_constants_ep.dart';
import 'package:retrofit/retrofit.dart';

import '../model/verify_email_request.dart';

part 'verify_email_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class VerifyEmailService {
  factory VerifyEmailService(Dio dio, {String baseUrl}) = _VerifyEmailService;

  @POST(AuthConstantsEp.verifyEmail)
  Future<String> verifyEmail(
      @Body() VerifyEmailRequest verifyEmailRequest);

  @POST(AuthConstantsEp.resendOtp)
  Future<String> resendOtp(@Body() VerifyEmailRequest verifyEmailRequest);
}
