import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:github_api_app/core/network/api_client.dart';
import 'package:github_api_app/features/github/domain/usecases/get_user_repo.dart';
import 'package:provider/provider.dart';

import 'features/github/data/datasources/github_remote_datasource.dart';
import 'features/github/data/repositories/github_repository_impl.dart';
import 'features/github/domain/usecases/get_user_profile.dart';
import 'features/github/domain/usecases/search_user.dart';
import 'features/github/presentation/controllers/github_controller.dart';
import 'features/github/presentation/pages/search_users_page.dart';

void main() {
  final apiClient = ApiClient();
  final remoteDatasource = GithubRemoteDatasource(apiClient);
  final repository = GithubRepositoryImpl(remoteDatasource);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => GithubController(
            searchUser: SearchUser(repository),
            getUserProfile: GetUserProfile(repository),
            getUserRepo: GetUserRepo(repository),
          )
        )
      ],
  child: MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SearchUsersPage(),
    );
  }
}
