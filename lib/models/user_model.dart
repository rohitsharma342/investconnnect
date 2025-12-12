class UserModel {
  final String id;
  final String name;
  final String email;
  final String profileImage;
  final String bio;
  final String userType;
  final String industry;
  final String location;
  final List<String> interests;
  final String investmentRange;
  final bool isOnline;
  final DateTime lastSeen;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.profileImage,
    required this.bio,
    required this.userType,
    required this.industry,
    required this.location,
    required this.interests,
    required this.investmentRange,
    this.isOnline = false,
    required this.lastSeen,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      profileImage: json['profileImage'] ?? '',
      bio: json['bio'] ?? '',
      userType: json['userType'] ?? 'investor',
      industry: json['industry'] ?? '',
      location: json['location'] ?? '',
      interests: List<String>.from(json['interests'] ?? []),
      investmentRange: json['investmentRange'] ?? '',
      isOnline: json['isOnline'] ?? false,
      lastSeen: DateTime.parse(json['lastSeen'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profileImage': profileImage,
      'bio': bio,
      'userType': userType,
      'industry': industry,
      'location': location,
      'interests': interests,
      'investmentRange': investmentRange,
      'isOnline': isOnline,
      'lastSeen': lastSeen.toIso8601String(),
    };
  }
}