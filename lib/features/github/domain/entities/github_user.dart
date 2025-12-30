class GithubUser {
  final String username;
  final String avatarUrl;
  final String profileUrl;
  final String? name;
  final int followers;
  final int repos;
  final String? bio;

  GithubUser({
    required this.username,
    required this.avatarUrl,
    required this.profileUrl,
    this.name,
    required this.followers,
    required this.repos,
    this.bio,
});
}