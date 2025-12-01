class FeedPost {
  final String id;
  final String authorId;
  final String authorName;
  final String authorImageUrl;
  final String content;
  final String? imageUrl;
  final DateTime timestamp;
  final int likes;
  final int comments;
  final bool isLiked;
  final String postType;
  final Map<String, dynamic>? additionalData;
  
  FeedPost({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorImageUrl,
    required this.content,
    this.imageUrl,
    required this.timestamp,
    required this.likes,
    required this.comments,
    required this.isLiked,
    required this.postType,
    this.additionalData,
  });
  
  factory FeedPost.fromJson(Map<String, dynamic> json) {
    return FeedPost(
      id: json['id'],
      authorId: json['authorId'],
      authorName: json['authorName'],
      authorImageUrl: json['authorImageUrl'],
      content: json['content'],
      imageUrl: json['imageUrl'],
      timestamp: DateTime.parse(json['timestamp']),
      likes: json['likes'] ?? 0,
      comments: json['comments'] ?? 0,
      isLiked: json['isLiked'] ?? false,
      postType: json['postType'],
      additionalData: json['additionalData'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'authorId': authorId,
      'authorName': authorName,
      'authorImageUrl': authorImageUrl,
      'content': content,
      'imageUrl': imageUrl,
      'timestamp': timestamp.toIso8601String(),
      'likes': likes,
      'comments': comments,
      'isLiked': isLiked,
      'postType': postType,
      'additionalData': additionalData,
    };
  }
}