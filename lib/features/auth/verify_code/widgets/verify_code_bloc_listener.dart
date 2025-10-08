import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/core/common/widgets/popups/loaders.dart';
import 'package:laza/core/constants/app_colors.dart';
import 'package:laza/core/helper/extensions.dart';
import 'package:laza/features/auth/verify_code/controller/cubit/verify_email_cubit.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../../core/routing/routes.dart';
import '../controller/cubit/verify_email_state.dart';

class VerifyCodeBlocListener extends StatelessWidget {
  final VoidCallback onWrongCode;

  const VerifyCodeBlocListener({
    super.key,
    required this.onWrongCode,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<VerifyEmailCubit, VerifyEmailState>(
      listener: (context, state) {
        switch (state) {
          case Loading():
            SpinKitPouringHourGlassRefined(color: AppColors.blue);
          case Success():
            Loaders.successSnackBar(context: context, title: state.response);
            context.pushNamedAndRemoveUntil(Routes.loginScreen,
                predicate: (route) => true);
            break;
          case Error():
            Loaders.errorSnackBar(
                context: context,
                title: state.errors!.entries.first.value!.first.toString());
            break;
          case ResendCodeSuccess():
            Loaders.warningSnackBar(context: context, title: state.message);
            break;
          case ResendCodeError():
            Loaders.errorSnackBar(
                context: context,
                title: state.errors!.entries.first.value!.first.toString());

          default:
            break;
        }
      },
      child: SizedBox.shrink(),
    );
  }
}
