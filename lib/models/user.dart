class User {
  final String id;
  final String name;
  final String email;
  final String bio;
  final String industry;
  final String profileImageUrl;
  final String userType;
  final List<String> investmentCriteria;
  final String fundingNeeds;
  final bool isOnline;
  
  User({
    required this.id,
    required this.name,
    required this.email,
    required this.bio,
    required this.industry,
    required this.profileImageUrl,
    required this.userType,
    required this.investmentCriteria,
    required this.fundingNeeds,
    this.isOnline = false,
  });
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      bio: json['bio'],
      industry: json['industry'],
      profileImageUrl: json['profileImageUrl'],
      userType: json['userType'],
      investmentCriteria: List<String>.from(json['investmentCriteria'] ?? []),
      fundingNeeds: json['fundingNeeds'] ?? '',
      isOnline: json['isOnline'] ?? false,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'bio': bio,
      'industry': industry,
      'profileImageUrl': profileImageUrl,
      'userType': userType,
      'investmentCriteria': investmentCriteria,
      'fundingNeeds': fundingNeeds,
      'isOnline': isOnline,
    };
  }
}