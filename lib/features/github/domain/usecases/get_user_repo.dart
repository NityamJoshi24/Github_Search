import 'package:github_api_app/features/github/domain/entities/github_repo.dart';
import 'package:github_api_app/features/github/domain/entities/github_user.dart';
import 'package:github_api_app/features/github/domain/repositories/github_repository.dart';

class GetUserRepo {
  final GithubRepository githubRepository;

  GetUserRepo(this.githubRepository);

  Future<List<GithubRepo>> call({
    required String username,
    required int page,
}) {
    return githubRepository.getUserRepo(username: username, page: page);
  }
}