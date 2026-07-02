import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../data/models/stream_model.dart';
import 'follow_button.dart';
import 'gradient_overlay.dart';
import 'stream_image.dart';
import 'stream_info.dart';
import 'viewer_badge.dart';

class StreamCard extends StatefulWidget {
  const StreamCard({
    super.key,
    required this.stream,
    this.onTap,
    this.onFollow,
    this.isFollowing = false,
  });

  final StreamModel stream;
  final VoidCallback? onTap;
  final VoidCallback? onFollow;
  final bool isFollowing;

  @override
  State<StreamCard> createState() => _StreamCardState();
}

class _StreamCardState extends State<StreamCard> {
  static const BorderRadius _borderRadius = BorderRadius.all(
    Radius.circular(28),
  );

  static const Duration _animationDuration = Duration(milliseconds: 180);

  static const List<BoxShadow> _shadow = [
    BoxShadow(
      color: AppColors.cardShadow,
      blurRadius: 18,
      offset: Offset(0, 8),
    ),
  ];

  bool _pressed = false;
  bool _hover = false;

  double get _scale {
    if (_pressed) return .97;
    if (_hover) return 1.02;
    return 1;
  }

  void _setPressed(bool value) {
    if (!mounted) return;

    setState(() {
      _pressed = value;
    });
  }

  void _setHover(bool value) {
    if (!mounted) return;

    setState(() {
      _hover = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = AnimatedScale(
      duration: _animationDuration,
      curve: Curves.easeOut,
      scale: _scale,
      child: Material(
        color: Colors.transparent,
        borderRadius: _borderRadius,
        child: InkWell(
          borderRadius: _borderRadius,
          splashColor: AppColors.white.withValues(alpha: .12),
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: widget.onTap,
          onTapDown: (_) => _setPressed(true),
          onTapUp: (_) => _setPressed(false),
          onTapCancel: () => _setPressed(false),
          child: DecoratedBox(
            decoration: const BoxDecoration(
              borderRadius: _borderRadius,
              boxShadow: _shadow,
            ),
            child: ClipRRect(
              borderRadius: _borderRadius,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  StreamImage(
                    heroTag: widget.stream.id,
                    imageUrl: widget.stream.image,
                  ),
                  const GradientOverlay(),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: ViewerBadge(
                      viewers: widget.stream.viewers,
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: StreamInfo(
                            name: widget.stream.name,
                            avatarUrl: widget.stream.avatarUrl,
                            countryFlag: widget.stream.countryFlag,
                          ),
                        ),
                        const SizedBox(width: 12),
                        FollowButton(
                          isFollowing: widget.isFollowing,
                          onPressed: widget.onFollow ?? () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (!kIsWeb) {
      return card;
    }

    return MouseRegion(
      onEnter: (_) => _setHover(true),
      onExit: (_) => _setHover(false),
      child: card,
    );
  }
}
