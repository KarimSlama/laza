import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/features/auth/sign_up/data/model/register_request_model.dart';
import 'package:laza/features/auth/sign_up/data/repository/register_repository.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterRepository registerRepository;
  RegisterCubit(this.registerRepository) : super(InitialState());

  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final passwordController = TextEditingController();
  final emailController = TextEditingController();

  void register() async {
    emit(Loading());
    final result = await registerRepository.register(RegisterRequestModel(
        email: emailController.text,
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        password: passwordController.text));

    result.when(
      success: (response) => emit(Success(response)),
      failure: (error) {
        emit(Error(errors: error.errorModel.errors));
      },
    );
  }

  @override
  Future<void> close() {
    firstNameController.dispose();
    lastNameController.dispose();
    passwordController.dispose();
    emailController.dispose();
    return super.close();
  }
}
