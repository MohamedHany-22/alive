import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';

class AvatarPlaceholder extends StatelessWidget {
  const AvatarPlaceholder({
    super.key,
    this.size = 38,
    this.iconSize,
  });

  final double size;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    final double avatarIconSize = iconSize ?? size * .52;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.transparent,
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.white,
          width: 1.5,
        ),
      ),
      child: Icon(
        Icons.person_outline_rounded,
        color: AppColors.white,
        size: avatarIconSize,
      ),
    );
  }
}