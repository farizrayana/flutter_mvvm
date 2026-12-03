import '../../domain/models/post.dart';
import '../services/post_service.dart';

/// Repository: mengatur data dari Service, mengubah JSON jadi Model,
/// dan tempat menaruh logika seperti caching atau error handling.
class PostRepository {
  final PostService _service;
  List<Post>? _cache;

  PostRepository(this._service);

  Future<List<Post>> getPosts({bool forceRefresh = false}) async {
    if (_cache != null && !forceRefresh) return _cache!;

    final raw = await _service.fetchPosts();
    _cache = raw
        .map((item) => Post.fromJson(item as Map<String, dynamic>))
        .toList();
    return _cache!;
  }
}
