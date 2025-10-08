import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';
import '../../../helper/helper_functions.dart';
import '../loaders/animation_loader.dart';

class FullScreenLoader {
  static void openLoadingDialog(String text, String animation, context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Container(
          color: AppHelperFunctions.isDark(context)
              ? AppColors.black
              : AppColors.white,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              SizedBox(height: 250),
              AnimationLoaderWidget(text: text, animation: animation),
            ],
          ),
        ),
      ),
    );
  }

  static stopLoading(context) {
    Navigator.pop(context);
  }
}
