import 'package:github_api_app/features/github/data/datasources/github_remote_datasource.dart';
import 'package:github_api_app/features/github/domain/repositories/github_repository.dart';

import '../../domain/entities/github_repo.dart';
import '../../domain/entities/github_user.dart';

class GithubRepositoryImpl implements GithubRepository{
  final GithubRemoteDatasource remoteDatasource;

  GithubRepositoryImpl(this.remoteDatasource);

  @override
  Future<List<GithubUser>> searchUser({
    required String query,
    required int page,
}) async {
    final models = await remoteDatasource.searchUser(query: query, page: page);

    return models;
  }

  @override
  Future<GithubUser> getUserProfile(String username) async {
    final model = await remoteDatasource.getUserProfile(username);

    return model;
  }

  @override
  Future<List<GithubRepo>> getUserRepo({
    required String username,
    required int page,
}) async {
    final models = await remoteDatasource.getUserRepos(username: username, page: page);

    return models;
  }
}