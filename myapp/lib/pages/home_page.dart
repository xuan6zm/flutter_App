import 'package:flutter/material.dart';

import '../data/mock_feed_data.dart';
import '../models/feed_item.dart';
import '../widgets/feed_list_item.dart';
import '../widgets/home_banner.dart';
import 'detail/news_detail_page.dart';
import 'detail/publisher_detail_page.dart';
import 'detail/topic_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _playingItemId;

  void _setPlaying(String? id) {
    setState(() => _playingItemId = id);
  }

  void _openNewsDetail(FeedItem item) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => NewsDetailPage(item: item),
      ),
    );
  }

  void _openTopic(BannerItem banner) {
    final topic = mockTopics[banner.topicId];
    if (topic == null) return;
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailPage(
          topicId: banner.topicId,
          title: topic.title,
          description: topic.description,
          tags: topic.tags,
        ),
      ),
    );
  }

  void _openPublisher(FeedItem item) {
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
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await Future<void>.delayed(const Duration(milliseconds: 600));
      },
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 4),
              child: HomeBanner(
                items: mockBanners,
                onTap: _openTopic,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
              child: Row(
                children: [
                  const Text(
                    '推荐',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '【占位】为你精选资讯',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = mockFeedItems[index];
                return FeedListItem(
                  item: item,
                  isPlaying: _playingItemId == item.id,
                  onPlayTap: () {
                    _setPlaying(
                      _playingItemId == item.id ? null : item.id,
                    );
                  },
                  onTap: () => _openNewsDetail(item),
                  onSourceTap: () => _openPublisher(item),
                );
              },
              childCount: mockFeedItems.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
        ],
      ),
    );
  }
}
