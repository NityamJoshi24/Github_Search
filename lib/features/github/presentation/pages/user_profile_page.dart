import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:github_api_app/features/github/presentation/controllers/github_controller.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/github_user.dart';

class UserProfilePage extends StatefulWidget {
  final String username;

  const UserProfilePage({super.key, required this.username});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = context.read<GithubController>();
      controller.loadUserProfile(widget.username);
      controller.loadUserRepos(widget.username);
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<GithubController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.username),
      ),
      body: _buildBody(vm),
    );
  }

  Widget _buildBody(GithubController vm) {
    if(vm.isLoading && vm.selectedUser == null) {
      return Center(child: CircularProgressIndicator(),);
    }

    if(vm.errorMessage != null) {
      return Center(child: CircularProgressIndicator(),);
    }

    final user = vm.selectedUser!;

    return Column(
      children: [
        _buildProfileHeader(user),
        Divider(),
        Expanded(child: _buildRepoList(vm))
      ],
    );
  }

  Widget _buildProfileHeader(GithubUser user) {
    return Padding(padding: EdgeInsets.all(16),
    child: Row(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundImage: NetworkImage(user.avatarUrl),
        ),
        SizedBox(width: 16,),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user.name ?? 'No Name',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4,),
            Text('@${user.username}'),
            SizedBox(height: 8,),
            Text('Followers : ${user.followers}'),
            Text('Public Repos : ${user.repos}'),
          ],
        ))
      ],
    ),
    );
  }

  Widget _buildRepoList(GithubController vm) {
    if(vm.repos.isEmpty) {
      return Center(child: Text('No Repositories Found'),);
    }
    
    return ListView.builder(
      itemCount: vm.repos.length,
        itemBuilder: (context, index) {
        final repo = vm.repos[index];

        return ListTile(
          title: Text(repo.name),
          subtitle: Text(repo.description ?? 'No Description'),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star, size: 16,),
              SizedBox(width: 4,),
              Text(repo.stars.toString()),
            ],
          ),
        );
        }
    );
  }
}
