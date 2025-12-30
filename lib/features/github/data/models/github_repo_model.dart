import 'package:github_api_app/features/github/domain/entities/github_repo.dart';

class GithubRepoModel extends GithubRepo{
  GithubRepoModel({
    required super.name,
    required super.fullName,
    required super.description,
    required super.stars,
    required super.language,
    required super.repoUrl,
});

  factory GithubRepoModel.fromJson(Map<String, dynamic> json) {
    return GithubRepoModel(
        name: json['name'] ?? '',
        fullName: json['full_name'] ?? '',
        description: json['description'],
        stars: json['stargazers_count'] ?? 0,
        language: json['language'],
        repoUrl: json['html_url'] ?? '',
    );
  }
}