import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';

class StreamImage extends StatelessWidget {
  const StreamImage({
    super.key,
    required this.heroTag,
    required this.imageUrl,
  });

  final String heroTag;
  final String imageUrl;

  static const BorderRadius _borderRadius = BorderRadius.all(
    Radius.circular(28),
  );

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: heroTag,
      child: ClipRRect(
        borderRadius: _borderRadius,
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          filterQuality: FilterQuality.high,
          fadeInDuration: const Duration(milliseconds: 300),
          fadeOutDuration: const Duration(milliseconds: 100),

          placeholder: (_, __) => const ColoredBox(
            color: AppColors.lightGrey,
          ),

          errorWidget: (_, __, ___) => const _ImageErrorWidget(),
        ),
      ),
    );
  }
}

class _ImageErrorWidget extends StatelessWidget {
  const _ImageErrorWidget();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.lightGrey,
      child: Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          color: AppColors.grey,
          size: 34,
        ),
      ),
    );
  }
}