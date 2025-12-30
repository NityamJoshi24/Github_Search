import 'package:flutter/material.dart';
import 'package:github_api_app/features/github/presentation/controllers/github_controller.dart';
import 'package:github_api_app/features/github/presentation/pages/user_profile_page.dart';
import 'package:provider/provider.dart';

class SearchUsersPage extends StatefulWidget {
  const SearchUsersPage({super.key});

  @override
  State<SearchUsersPage> createState() => _SearchUsersPageState();
}

class _SearchUsersPageState extends State<SearchUsersPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if(_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        context.read<GithubController>().search(_controller.text);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<GithubController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Github Explorer'),
      ),
      body: Column(
        children: [
          _buildSearchBar(vm),
          Expanded(child: _buildContent(vm)),
        ],
      ),
    );
  }

  Widget _buildSearchBar(GithubController vm) {
    return Padding(padding: EdgeInsets.all(12),
    child: TextField(
      controller: _controller,
      decoration: InputDecoration(
        hintText: 'Search User',
        border: OutlineInputBorder(),
      ),
      onSubmitted: (value) {
        if(value.isEmpty) return;

        context.read<GithubController>().search(value, refresh: true);
      },
    ),
    );
  }
  Widget _buildContent(GithubController vm) {
    if(vm.isLoading && vm.users.isEmpty) {
      return Center(child: CircularProgressIndicator(),);
    }

    if(vm.errorMessage != null && vm.users.isEmpty) {
      return Center(child: Text(vm.errorMessage!),);
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: vm.users.length + (vm.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if(index >= vm.users.length) {
          return Padding(padding: EdgeInsets.all(16),
          child: CircularProgressIndicator(),
          );
        }

        final user = vm.users[index];

        return ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(user.avatarUrl),
          ),
          title: Text(user.username),
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => UserProfilePage(username: user.username,)));
          },
        );
      },
    );
  }
}