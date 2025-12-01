class Message {
  final String id;
  final String senderId;
  final String receiverId;
  final String content;
  final DateTime timestamp;
  final bool isRead;
  final String senderName;
  final String senderImageUrl;
  
  Message({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.timestamp,
    required this.isRead,
    required this.senderName,
    required this.senderImageUrl,
  });
  
  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      content: json['content'],
      timestamp: DateTime.parse(json['timestamp']),
      isRead: json['isRead'] ?? false,
      senderName: json['senderName'],
      senderImageUrl: json['senderImageUrl'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
      'senderName': senderName,
      'senderImageUrl': senderImageUrl,
    };
  }
}

class Conversation {
  final String id;
  final String participantId;
  final String participantName;
  final String participantImageUrl;
  final Message lastMessage;
  final int unreadCount;
  final bool isOnline;
  
  Conversation({
    required this.id,
    required this.participantId,
    required this.participantName,
    required this.participantImageUrl,
    required this.lastMessage,
    required this.unreadCount,
    this.isOnline = false,
  });
}