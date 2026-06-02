import 'package:flutter/material.dart';

import '../models/feed_item.dart';
import 'inline_video_player.dart';

class FeedListItem extends StatelessWidget {
  const FeedListItem({
    super.key,
    required this.item,
    required this.isPlaying,
    required this.onPlayTap,
    required this.onTap,
    required this.onSourceTap,
  });

  final FeedItem item;
  final bool isPlaying;
  final VoidCallback onPlayTap;
  final VoidCallback onTap;
  final VoidCallback onSourceTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 8),
            _VideoArea(
              item: item,
              isPlaying: isPlaying,
              onPlayTap: onPlayTap,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                GestureDetector(
                  onTap: onSourceTap,
                  child: Text(
                    item.source,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  item.publishTime,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const Spacer(),
                Text(
                  '${item.readCount}阅读',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(width: 8),
                Text(
                  '${item.commentCount}评论',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
            const Divider(height: 1),
          ],
        ),
      ),
    );
  }
}

class _VideoArea extends StatelessWidget {
  const _VideoArea({
    required this.item,
    required this.isPlaying,
    required this.onPlayTap,
  });

  final FeedItem item;
  final bool isPlaying;
  final VoidCallback onPlayTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: isPlaying
          ? InlineVideoPlayer(
              videoUrl: item.videoUrl,
              aspectRatio: 16 / 9,
            )
          : GestureDetector(
              onTap: onPlayTap,
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(color: Color(item.thumbnailColor)),
                    Center(
                      child: Icon(
                        Icons.play_circle_fill,
                        size: 56,
                        color: Colors.white.withValues(alpha: 0.92),
                      ),
                    ),
                    Positioned(
                      left: 8,
                      bottom: 8,
                      right: 8,
                      child: Text(
                        item.summary,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          shadows: [
                            Shadow(
                              blurRadius: 4,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
