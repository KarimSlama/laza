import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:laza/core/constants/app_colors.dart';

class SnakeBarRowOfItemText extends StatelessWidget {
  final String title, message;
  const SnakeBarRowOfItemText({
    super.key,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Iconsax.warning_2, color: AppColors.white),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: const TextStyle(color: AppColors.white)),
              if (message.isNotEmpty)
                Text(message, style: const TextStyle(color: AppColors.white)),
            ],
          ),
        ),
      ],
    );
  }
}
