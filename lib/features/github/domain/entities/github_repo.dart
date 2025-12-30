class GithubRepo {
  final String name;
  final String fullName;
  final String? description;
  final int stars;
  final String? language;
  final String repoUrl;

  GithubRepo({
    required this.name,
    required this.fullName,
    this.description,
    required this.stars,
    this.language,
    required this.repoUrl,
});
}