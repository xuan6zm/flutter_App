import 'package:flutter/material.dart';

import '../../data/mock_feed_data.dart';
import 'news_detail_page.dart';

class TopicDetailPage extends StatelessWidget {
  const TopicDetailPage({
    super.key,
    required this.topicId,
    required this.title,
    required this.description,
    required this.tags,
  });

  final String topicId;
  final String title;
  final String description;
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    final related = mockFeedItems.take(5).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('专题详情')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.primaryContainer,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.95),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tags
                .map(
                  (t) => Chip(
                    label: Text(t),
                    backgroundColor:
                        Theme.of(context).colorScheme.surfaceContainerHighest,
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 20),
          Text(
            '专题收录 · $topicId',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
          const SizedBox(height: 16),
          const Text(
            '【占位】专题文章',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...related.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text('${item.source} · ${item.publishTime}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => NewsDetailPage(item: item),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
