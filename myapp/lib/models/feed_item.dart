class BannerItem {
  const BannerItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.colorValue,
    required this.topicId,
  });

  final String id;
  final String title;
  final String subtitle;
  final int colorValue;
  final String topicId;
}

class FeedItem {
  const FeedItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.source,
    required this.publisherId,
    required this.publishTime,
    required this.readCount,
    required this.commentCount,
    required this.videoUrl,
    required this.thumbnailColor,
    required this.bodyParagraphs,
  });

  final String id;
  final String title;
  final String summary;
  final String source;
  final String publisherId;
  final String publishTime;
  final String readCount;
  final String commentCount;
  final String videoUrl;
  final int thumbnailColor;
  final List<String> bodyParagraphs;
}
