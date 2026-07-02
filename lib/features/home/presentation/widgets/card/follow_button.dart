import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_style.dart';

class FollowButton extends StatefulWidget {
  const FollowButton({
    super.key,
    required this.isFollowing,
    required this.onPressed,
  });

  final bool isFollowing;
  final VoidCallback onPressed;

  @override
  State<FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends State<FollowButton> {
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails _) {
    setState(() => _isPressed = true);
  }

  void _handleTapEnd() {
    if (mounted) {
      setState(() => _isPressed = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      scale: _isPressed ? .97 : 1,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          splashColor: AppColors.white.withValues(alpha: .20),
          highlightColor: Colors.transparent,
          onTap: widget.onPressed,
          onTapDown: _handleTapDown,
          onTapUp: (_) => _handleTapEnd(),
          onTapCancel: _handleTapEnd,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: widget.isFollowing
                  ? AppColors.white
                  : AppColors.followButton,
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              style: AppTextStyle.followButton,
              child: Text(
                widget.isFollowing ? "Following" : "+ Follow",
              ),
            ),
          ),
        ),
      ),
    );
  }
}