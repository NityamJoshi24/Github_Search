class ApiEndpoints {
  ApiEndpoints._();

  static const String users = '/users';
  static const String repos = '/repos';
  static const String search = '/search';

  static const String searchUser = '$search/users';

  static String userProfiles(String username) => '$users/$username';

  static String userRepos(String username) => '$users/$username/$repos';

  static String repoDetails(String owner, String repo) => '$repos/$owner/$repo';
}