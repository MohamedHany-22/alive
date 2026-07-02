import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class CountryChip extends StatelessWidget {
  final String title;
  final String? flag;
  final bool isSelected;
  final VoidCallback onTap;

  const CountryChip({
    super.key,
    required this.title,
    this.flag,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutBack,
      scale: 1,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        margin: const EdgeInsets.only(right: 10),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 9,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withValues(alpha: .08)
                    : AppColors.lightGrey,

                borderRadius: BorderRadius.circular(24),

                border: isSelected
                    ? Border.all(
                  color: AppColors.primary,
                  width: 1.8,
                )
                    : null,

                boxShadow: isSelected
                    ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: .08),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (flag != null) ...[
                    Text(
                      flag!,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(width: 8),
                  ],
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 250),
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.black
                          : AppColors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    child: Text(title),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}