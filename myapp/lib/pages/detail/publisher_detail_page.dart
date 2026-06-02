import 'package:flutter/material.dart';

import '../../data/mock_feed_data.dart';
import 'news_detail_page.dart';

class PublisherDetailPage extends StatelessWidget {
  const PublisherDetailPage({
    super.key,
    required this.publisherId,
    required this.name,
    required this.bio,
    required this.fans,
  });

  final String publisherId;
  final String name;
  final String bio;
  final String fans;

  @override
  Widget build(BuildContext context) {
    final articles =
        mockFeedItems.where((e) => e.publisherId == publisherId).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('媒体号')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Text(
                  name.isNotEmpty ? name[0] : '?',
                  style: TextStyle(
                    fontSize: 28,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      fans,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton(
                onPressed: () {},
                child: const Text('关注'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(bio, style: const TextStyle(height: 1.6)),
          const SizedBox(height: 8),
          Text(
            'ID: $publisherId',
            style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
          ),
          const SizedBox(height: 24),
          const Text(
            '【占位】TA 的文章',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (articles.isEmpty)
            const Text('暂无文章')
          else
            ...articles.map(
              (item) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text('${item.publishTime} · ${item.readCount}阅读'),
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
        ],
      ),
    );
  }
}
