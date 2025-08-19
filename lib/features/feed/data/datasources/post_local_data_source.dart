
import 'package:hive/hive.dart';
import 'package:mini_social_feed_getx/features/feed/domain/entities/post.dart';
import 'package:mini_social_feed_getx/features/feed/domain/entities/user.dart';

class PostLocalDataSource {
  final Box<Post> _postBox = Hive.box<Post>('posts');
  final Box<User> _userBox = Hive.box<User>('users');
  final Box _likesBox = Hive.box('likes');

  Future<void> saveUsers(List<User> users) async {
    await _userBox.clear();
    for (final u in users) {
      await _userBox.put(u.id, u);
    }
  }

  List<User> getUsers() => _userBox.values.toList();

  Future<void> cachePosts(List<Post> posts, {bool refresh = false}) async {
    if (refresh) await _postBox.clear();
    for (final p in posts) {
      await _postBox.put(p.id, p);
    }
  }

  List<Post> getAllPosts() => _postBox.values.toList()..sort((a,b)=>b.createdAt.compareTo(a.createdAt));

  bool getLike(int postId) => _likesBox.get(postId, defaultValue: false) as bool;

  Future<void> setLike(int postId, bool liked) async => _likesBox.put(postId, liked);
}
