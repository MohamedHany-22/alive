import 'package:assignmentwork1/core/extensions/number_formatter_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_style.dart';

class ViewerBadge extends StatelessWidget {
  const ViewerBadge({
    super.key,
    required this.viewers,
  });

  final String viewers;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 32,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: AppColors.black.withValues(alpha: .65),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.visibility_rounded,
            size: 16,
            color: AppColors.white,
          ),
          const SizedBox(width: 6),
          Text(
            viewers.formatViews(),
            style: AppTextStyle.viewerCount,
          ),
        ],
      ),
    );
  }
}