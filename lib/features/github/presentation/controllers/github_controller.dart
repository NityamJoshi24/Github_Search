import 'package:flutter/cupertino.dart';
import 'package:github_api_app/features/github/domain/entities/github_user.dart';
import 'package:github_api_app/features/github/domain/usecases/get_user_profile.dart';
import 'package:github_api_app/features/github/domain/usecases/get_user_repo.dart';
import 'package:github_api_app/features/github/domain/usecases/search_user.dart';

import '../../domain/entities/github_repo.dart';

class GithubController extends ChangeNotifier{
  final SearchUser searchUser;
  final GetUserProfile getUserProfile;
  final GetUserRepo getUserRepo;

  GithubController({
    required this.searchUser,
    required this.getUserProfile,
    required this.getUserRepo,
});

  List<GithubUser> users = [];
  GithubUser? selectedUser;
  List<GithubRepo> repos = [];

  bool isLoading = false;
  String? errorMessage;

  int currentPage = 1;
  bool hasMore = true;

  Future<void> search(String query, {bool refresh = false}) async {
    if(isLoading) return;

    if(refresh) {
      currentPage = 1;
      hasMore = true;
      users.clear();
    }

    if(!hasMore) return;

    _setLoading(true);

    try{
      final result = await searchUser(
        query: query,
        page: currentPage,
      );

      if(result.isEmpty) {
        hasMore = false;
      } else {
        users.addAll(result);
        currentPage++;
      }

      errorMessage = null;
    } catch (e) {
      errorMessage = 'Failed to load users';
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadUserProfile(String username) async {
    _setLoading(true);

    try{
      selectedUser = await getUserProfile(username);
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Failed to load user profiles';
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadUserRepos(String username) async {
    _setLoading(true);

    try{
      repos = await getUserRepo(username: username, page: 1);
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Failed to load repositories';
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}