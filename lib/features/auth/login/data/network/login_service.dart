import 'package:dio/dio.dart';
import 'package:laza/core/networking/api_constants.dart';
import 'package:laza/features/auth/auth_constants_ep.dart';
import 'package:laza/features/auth/login/data/model/login_response.dart';
import 'package:retrofit/retrofit.dart';

import '../model/login_request.dart';

part 'login_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class LoginService {
  factory LoginService(Dio dio, {String baseUrl}) = _LoginService;

  @POST(AuthConstantsEp.login)
  Future<LoginResponse> login(@Body() LoginRequest loginRequest);
}
