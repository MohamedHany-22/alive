import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../data/models/stream_model.dart';
import 'stream_card.dart';

class StreamGrid extends StatelessWidget {
  const StreamGrid({
    super.key,
    required this.streams,
  });

  final List<StreamModel> streams;

  static const _padding = EdgeInsets.fromLTRB(
    16,
    12,
    16,
    100,
  );

  static const _spacing = 16.0;

  @override
  Widget build(BuildContext context) {
    return MasonryGridView.count(
      padding: _padding,
      crossAxisCount: 2,
      mainAxisSpacing: _spacing,
      crossAxisSpacing: _spacing,
      physics: const BouncingScrollPhysics(),
      itemCount: streams.length,
      itemBuilder: (context, index) {
        final stream = streams[index];

        return TweenAnimationBuilder<double>(
          duration: Duration(
            milliseconds: 350 + (index * 120),
          ),
          curve: Curves.easeOutCubic,
          tween: Tween(
            begin: 0,
            end: 1,
          ),
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(
                  0,
                  40 * (1 - value),
                ),
                child: Transform.scale(
                  scale: .95 + (.05 * value),
                  child: child,
                ),
              ),
            );
          },
          child: SizedBox(
            height: index.isEven ? 340 : 300,
            child: StreamCard(
              stream: stream,
              onTap: () {
                // TODO: Open Live Screen
              },
              onFollow: () {
                // TODO: Follow Streamer
              },
            ),
          ),
        );
      },
    );
  }
}