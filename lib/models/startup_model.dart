import 'user_model.dart';

class StartupModel {
  final String id;
  final String name;
  final String description;
  final String logo;
  final String industry;
  final String location;
  final String fundingStage;
  final String fundingAmount;
  final List<String> tags;
  final UserModel founder;
  final int employeeCount;
  final DateTime foundedDate;
  final bool isTrending;
  final double rating;

  StartupModel({
    required this.id,
    required this.name,
    required this.description,
    required this.logo,
    required this.industry,
    required this.location,
    required this.fundingStage,
    required this.fundingAmount,
    required this.tags,
    required this.founder,
    required this.employeeCount,
    required this.foundedDate,
    this.isTrending = false,
    required this.rating,
  });

  factory StartupModel.fromJson(Map<String, dynamic> json) {
    return StartupModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      logo: json['logo'] ?? '',
      industry: json['industry'] ?? '',
      location: json['location'] ?? '',
      fundingStage: json['fundingStage'] ?? '',
      fundingAmount: json['fundingAmount'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      founder: UserModel.fromJson(json['founder'] ?? {}),
      employeeCount: json['employeeCount'] ?? 0,
      foundedDate: DateTime.parse(json['foundedDate'] ?? DateTime.now().toIso8601String()),
      isTrending: json['isTrending'] ?? false,
      rating: (json['rating'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'logo': logo,
      'industry': industry,
      'location': location,
      'fundingStage': fundingStage,
      'fundingAmount': fundingAmount,
      'tags': tags,
      'founder': founder.toJson(),
      'employeeCount': employeeCount,
      'foundedDate': foundedDate.toIso8601String(),
      'isTrending': isTrending,
      'rating': rating,
    };
  }
}