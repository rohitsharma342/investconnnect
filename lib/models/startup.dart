class Startup {
  final String id;
  final String name;
  final String description;
  final String industry;
  final String stage;
  final String fundingGoal;
  final String imageUrl;
  final List<String> tags;
  final double rating;
  final int followers;
  final String founderId;
  final String founderName;
  final DateTime createdAt;
  final bool isTrending;
  
  Startup({
    required this.id,
    required this.name,
    required this.description,
    required this.industry,
    required this.stage,
    required this.fundingGoal,
    required this.imageUrl,
    required this.tags,
    required this.rating,
    required this.followers,
    required this.founderId,
    required this.founderName,
    required this.createdAt,
    this.isTrending = false,
  });
  
  factory Startup.fromJson(Map<String, dynamic> json) {
    return Startup(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      industry: json['industry'],
      stage: json['stage'],
      fundingGoal: json['fundingGoal'],
      imageUrl: json['imageUrl'],
      tags: List<String>.from(json['tags'] ?? []),
      rating: (json['rating'] ?? 0.0).toDouble(),
      followers: json['followers'] ?? 0,
      founderId: json['founderId'],
      founderName: json['founderName'],
      createdAt: DateTime.parse(json['createdAt']),
      isTrending: json['isTrending'] ?? false,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'industry': industry,
      'stage': stage,
      'fundingGoal': fundingGoal,
      'imageUrl': imageUrl,
      'tags': tags,
      'rating': rating,
      'followers': followers,
      'founderId': founderId,
      'founderName': founderName,
      'createdAt': createdAt.toIso8601String(),
      'isTrending': isTrending,
    };
  }
}