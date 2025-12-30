import 'package:github_api_app/features/github/domain/entities/github_user.dart';
import 'package:github_api_app/features/github/domain/repositories/github_repository.dart';

class SearchUser {
  final GithubRepository githubRepository;

  SearchUser(this.githubRepository);

  Future<List<GithubUser>> call({
    required String query,
    required int page,
}) {
    return githubRepository.searchUser(query: query, page: page);
  }
}