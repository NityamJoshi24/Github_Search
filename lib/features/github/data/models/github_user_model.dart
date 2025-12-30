import 'package:github_api_app/features/github/domain/entities/github_user.dart';

class GithubUserModel extends GithubUser{
  GithubUserModel({
    required super.username,
    required super.avatarUrl,
    required super.profileUrl,
    required super.name,
    required super.followers,
    required super.repos,
    required super.bio,
});

  factory GithubUserModel.fromJson(Map<String, dynamic> json) {
    return GithubUserModel(
      username: json['login'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      profileUrl: json['html_url'] ?? '',
      name: json['name'],
      followers: json['followers'] ?? 0,
      repos: json['public_repos'] ?? 0,
      bio: json['bio'],
    );
  }

}