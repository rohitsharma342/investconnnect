import 'user_model.dart';

class ConnectionRequestModel {
  final String id;
  final String fromUserId;
  final String toUserId;
  final String status;
  final String message;
  final DateTime createdAt;
  final DateTime? respondedAt;
  final UserModel fromUser;
  final UserModel toUser;

  ConnectionRequestModel({
    required this.id,
    required this.fromUserId,
    required this.toUserId,
    required this.status,
    required this.message,
    required this.createdAt,
    this.respondedAt,
    required this.fromUser,
    required this.toUser,
  });

  factory ConnectionRequestModel.fromJson(Map<String, dynamic> json) {
    return ConnectionRequestModel(
      id: json['id'] ?? '',
      fromUserId: json['fromUserId'] ?? '',
      toUserId: json['toUserId'] ?? '',
      status: json['status'] ?? 'pending',
      message: json['message'] ?? '',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      respondedAt: json['respondedAt'] != null
          ? DateTime.parse(json['respondedAt'])
          : null,
      fromUser: UserModel.fromJson(json['fromUser'] ?? {}),
      toUser: UserModel.fromJson(json['toUser'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'status': status,
      'message': message,
      'createdAt': createdAt.toIso8601String(),
      'respondedAt': respondedAt?.toIso8601String(),
      'fromUser': fromUser.toJson(),
      'toUser': toUser.toJson(),
    };
  }
}