import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/post_viewmodel.dart';

/// View: hanya menampilkan data dan meneruskan aksi user ke ViewModel.
class PostView extends StatelessWidget {
  const PostView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PostViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Post (MVVM)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => vm.loadPosts(forceRefresh: true),
          ),
        ],
      ),
      body: _buildBody(vm),
    );
  }

  Widget _buildBody(PostViewModel vm) {
    if (vm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (vm.errorMessage != null) {
      return Center(child: Text(vm.errorMessage!));
    }
    return ListView.builder(
      itemCount: vm.posts.length,
      itemBuilder: (context, index) {
        final post = vm.posts[index];
        return ListTile(
          leading: CircleAvatar(child: Text('${post.id}')),
          title: Text(post.title),
          subtitle: Text(post.body, maxLines: 2, overflow: TextOverflow.ellipsis),
        );
      },
    );
  }
}
