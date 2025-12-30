import 'package:github_api_app/core/network/api_client.dart';
import 'package:github_api_app/core/network/api_endpoints.dart';
import 'package:github_api_app/features/github/data/models/github_repo_model.dart';
import 'package:github_api_app/features/github/data/models/github_user_model.dart';

class GithubRemoteDatasource {
  final ApiClient apiClient;

  GithubRemoteDatasource(this.apiClient);

  Future<List<GithubUserModel>> searchUser({
    required String query,
    required int page,
    int perPage = 10,
}) async {
    final response = await apiClient.dio.get(
      ApiEndpoints.searchUser,
      queryParameters: {
        'q' : query,
        'page' : page,
        'per_page' : perPage,
      }
    );

    final List items = response.data['items'] as List;

    return items.map((json) => GithubUserModel.fromJson(json)).toList();
  }

  Future<GithubUserModel> getUserProfile(String username) async {
    final response = await apiClient.dio.get(
      ApiEndpoints.userProfiles(username)
    );
    return GithubUserModel.fromJson(response.data);
  }

  Future<List<GithubRepoModel>> getUserRepos({
    required String username,
    required int page,
    int perPage = 10,
}) async {
    final response = await apiClient.dio.get(
      ApiEndpoints.userRepos(username),
      queryParameters: {
        'page' : page,
        'per_page' : perPage,
      }
    );

    print('🌐 Raw API response: ${response.data}');

    final List data = response.data as List;

    return data.map((json) => GithubRepoModel.fromJson(json)).toList();

  }
}