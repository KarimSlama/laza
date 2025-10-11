import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../constants/app_colors.dart';

class MainElevatedButton extends StatelessWidget {
  final String? image;
  final String text;
  final Color? color;
  final VoidCallback onPressed;
  final bool isOffstage;
  final EdgeInsetsDirectional? padding;
  final double radius;

  const MainElevatedButton({
    super.key,
    this.image,
    required this.text,
    this.padding = const EdgeInsetsDirectional.all(22),
    this.isOffstage = false,
    this.color = AppColors.primary,
    required this.onPressed,
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 10.w,
        children: [
          Offstage(
            offstage: isOffstage,
            child: SvgPicture.asset(image ?? '', width: 22.w, height: 22.h),
          ),
          Text(text),
        ],
      ),
    );
  }
}
