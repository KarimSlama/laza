import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/core/common/widgets/popups/loaders.dart';
import 'package:laza/core/helper/extensions.dart';
import 'package:laza/core/routing/routes.dart';
import 'package:laza/gen/assets.gen.dart';

import '../../../../core/common/widgets/popups/full_screen_loader.dart';
import '../controller/register_cubit.dart';
import '../controller/register_state.dart';

class RegisterBlocListener extends StatelessWidget {
  const RegisterBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        switch (state) {
          case Loading():
            FullScreenLoader.openLoadingDialog(
                'We are Proccessing your data....',
                Assets.animations.loadingPaper,
                context);
          case Success():
            FullScreenLoader.stopLoading(context);

            Loaders.successSnackBar(
                context: context, title: state.response.message);
            context.pushNamedAndRemoveUntil(Routes.verifyCodeScreen,
                arguments: context.read<RegisterCubit>().emailController.text,
                predicate: (route) => true);
            break;
          case Error():
            FullScreenLoader.stopLoading(context);
            Loaders.errorSnackBar(
                context: context,
                title: state.errors!.entries.first.value!.first.toString());
            break;
          default:
            break;
        }
      },
      child: SizedBox.shrink(),
    );
  }
}
