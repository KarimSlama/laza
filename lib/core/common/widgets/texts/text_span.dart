import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:laza/core/constants/app_colors.dart';

class SpanText extends StatelessWidget {
  final String text, actionText;
  final VoidCallback? actionTextOnTap;
  final bool isSmall, isActionCenter;
  final TextStyle? textStyle;
  final TextAlign textAlign;
  final TextStyle? actionTextStyle;
  const SpanText({
    super.key,
    required this.text,
    required this.actionText,
    this.actionTextOnTap,
    this.isSmall = false,
    this.textStyle,
    this.actionTextStyle,
    this.isActionCenter = false,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      textAlign: textAlign,
      TextSpan(
        children: [
          TextSpan(
              text: '$text ',
              style: isSmall
                  ? Theme.of(context).textTheme.bodyMedium
                  : textStyle ?? Theme.of(context).textTheme.titleMedium),
          TextSpan(
            recognizer: TapGestureRecognizer()..onTap = actionTextOnTap,
            text: actionText,
            style: isSmall
                ? actionTextStyle ??
                    Theme.of(context).textTheme.bodyMedium!.apply(
                          color: AppColors.blue,
                        )
                : actionTextStyle ??
                    Theme.of(context).textTheme.titleMedium!.apply(
                          color: AppColors.blue,
                        ),
          ),
        ],
      ),
    );
  }
}
