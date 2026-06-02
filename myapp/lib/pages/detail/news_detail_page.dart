import 'package:flutter/material.dart';

import '../../data/mock_feed_data.dart';
import '../../models/feed_item.dart';
import '../../widgets/inline_video_player.dart';
import 'publisher_detail_page.dart';

class NewsDetailPage extends StatelessWidget {
  const NewsDetailPage({super.key, required this.item});

  final FeedItem item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('资讯详情')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            item.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  height: 1.35,
                ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  final pub = mockPublishers[item.publisherId];
                  if (pub == null) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => PublisherDetailPage(
                        publisherId: item.publisherId,
                        name: pub.name,
                        bio: pub.bio,
                        fans: pub.fans,
                      ),
                    ),
                  );
                },
                child: Text(
                  item.source,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                item.publishTime,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${item.readCount}阅读 · ${item.commentCount}评论',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: InlineVideoPlayer(
              videoUrl: item.videoUrl,
              aspectRatio: 16 / 9,
              autoPlay: true,
            ),
          ),
          const SizedBox(height: 16),
          ...item.bodyParagraphs.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                p,
                style: const TextStyle(fontSize: 16, height: 1.7),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            '【占位】相关推荐',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...mockFeedItems
              .where((e) => e.id != item.id)
              .take(3)
              .map(
                (related) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    related.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => NewsDetailPage(item: related),
                      ),
                    );
                  },
                ),
              ),
        ],
      ),
    );
  }
}
