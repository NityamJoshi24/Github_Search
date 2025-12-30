import 'package:github_api_app/features/github/domain/entities/github_user.dart';
import 'package:github_api_app/features/github/domain/repositories/github_repository.dart';

class GetUserProfile {
  final GithubRepository githubRepository;

  GetUserProfile(this.githubRepository);

  Future<GithubUser> call(String username) {
    return githubRepository.getUserProfile(username);
  }
}