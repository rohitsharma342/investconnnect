class ConnectionRequest {
  final String id;
  final String senderId;
  final String receiverId;
  final String senderName;
  final String senderImageUrl;
  final String senderBio;
  final String senderIndustry;
  final String message;
  final DateTime timestamp;
  final String status;
  final String requestType;
  
  ConnectionRequest({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.senderName,
    required this.senderImageUrl,
    required this.senderBio,
    required this.senderIndustry,
    required this.message,
    required this.timestamp,
    required this.status,
    required this.requestType,
  });
  
  factory ConnectionRequest.fromJson(Map<String, dynamic> json) {
    return ConnectionRequest(
      id: json['id'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      senderName: json['senderName'],
      senderImageUrl: json['senderImageUrl'],
      senderBio: json['senderBio'],
      senderIndustry: json['senderIndustry'],
      message: json['message'],
      timestamp: DateTime.parse(json['timestamp']),
      status: json['status'],
      requestType: json['requestType'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'senderName': senderName,
      'senderImageUrl': senderImageUrl,
      'senderBio': senderBio,
      'senderIndustry': senderIndustry,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
      'status': status,
      'requestType': requestType,
    };
  }
}