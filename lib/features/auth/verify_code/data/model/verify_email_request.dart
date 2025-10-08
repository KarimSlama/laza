import 'package:json_annotation/json_annotation.dart';
part 'verify_email_request.g.dart';

@JsonSerializable()
class VerifyEmailRequest {
  final String email;
  final String? otp;

  const VerifyEmailRequest({required this.email, this.otp});

  Map<String, dynamic> toJson() => _$VerifyEmailRequestToJson(this);
}
