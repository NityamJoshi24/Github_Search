import 'package:github_api_app/features/github/domain/entities/github_repo.dart';
import 'package:github_api_app/features/github/domain/entities/github_user.dart';

abstract class GithubRepository {
  Future<List<GithubUser>> searchUser({
    required String query,
    required int page,
});

  Future<GithubUser> getUserProfile(String username);

  Future<List<GithubRepo>> getUserRepo({
    required String username,
    required int page,
});
}