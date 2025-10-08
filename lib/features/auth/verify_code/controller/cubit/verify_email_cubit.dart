import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/features/auth/verify_code/controller/cubit/verify_email_state.dart';
import 'package:laza/features/auth/verify_code/data/model/verify_email_request.dart';
import 'package:laza/features/auth/verify_code/data/repository/verify_email_repository.dart';

class VerifyEmailCubit extends Cubit<VerifyEmailState> {
  final VerifyEmailRepository emailRepository;
  VerifyEmailCubit(this.emailRepository) : super(InitialState());

  void verifyEmail(email, otp) async {
    emit(Loading());

    final result = await emailRepository
        .verifyEmail(VerifyEmailRequest(email: email, otp: otp));

    result.when(
      success: (response) => emit(Success(response)),
      failure: (errorHandler) {
        print(
            'error in verify email is ${errorHandler.errorModel.errors!.entries.first.value!.first}');
        emit(Error(errors: errorHandler.errorModel.errors));
      },
    );
  }

  void resendOtp(email) async {
    emit(ResendCodeLoading());
    final result =
        await emailRepository.resendOtp(VerifyEmailRequest(email: email));

    result.when(
      success: (response) => emit(ResendCodeSuccess(response)),
      failure: (errorHandler) {
        print(
            'error in resend is ${errorHandler.errorModel.errors!.entries.first.value!.first}');
        emit(ResendCodeError(errors: errorHandler.errorModel.errors));
      },
    );
  }

}
