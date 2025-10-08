import 'package:dio/dio.dart';
import 'package:laza/core/networking/api_constants.dart';
import 'package:laza/features/auth/auth_constants_ep.dart';
import 'package:laza/features/auth/sign_up/data/model/register_response_model.dart';
import 'package:retrofit/retrofit.dart';

import '../model/register_request_model.dart';

part 'register_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class RegisterService {
  factory RegisterService(Dio dio, {String baseUrl}) = _RegisterService;

  @POST(AuthConstantsEp.register)
  Future<RegisterResponseModel> register(
      @Body() RegisterRequestModel registerRequestModel);
}
