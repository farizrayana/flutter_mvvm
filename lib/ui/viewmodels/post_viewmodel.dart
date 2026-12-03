import 'package:flutter/foundation.dart';

import '../../data/repositories/post_repository.dart';
import '../../domain/models/post.dart';

/// ViewModel: menyimpan state untuk View dan memberi tahu View
/// lewat notifyListeners() ketika data berubah.
class PostViewModel extends ChangeNotifier {
  final PostRepository _repository;

  PostViewModel(this._repository);

  List<Post> _posts = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Post> get posts => _posts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadPosts({bool forceRefresh = false}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _posts = await _repository.getPosts(forceRefresh: forceRefresh);
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
