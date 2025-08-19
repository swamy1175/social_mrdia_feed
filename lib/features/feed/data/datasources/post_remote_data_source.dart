
import 'dart:math';
import 'package:mini_social_feed_getx/core/network/api_client.dart';
import 'package:mini_social_feed_getx/features/feed/data/models/post_model.dart';
import 'package:mini_social_feed_getx/features/feed/data/models/user_model.dart';

class PostRemoteDataSource {
  final ApiClient api;
  PostRemoteDataSource(this.api);

  Future<List<PostModel>> fetchPosts(int page, int limit) async {
    try {
      final res = await api.get(
        'https://jsonplaceholder.typicode.com/posts',
        query: {'_page': page, '_limit': limit},
      );
      final List list = res.data as List;
      return list.map((e) => PostModel.fromJson(e)).toList();
    } catch (e) {
      // fallback offline posts
      return List.generate(limit, (i) => PostModel(
        id: (page - 1) * limit + i,
        userId: 1,
        title: 'Mock Post ${(page - 1) * limit + i}',
        body: 'This is mock content shown when API fails.',
      ));
    }
  }


  Future<List<UserModel>> fetchUsers() async {
    try {
      final res = await api.get(
        'https://jsonplaceholder.typicode.com/users',
      );
      final List list = res.data as List;
      return list.map((e) => UserModel.fromJson(e)).toList();
    } catch (e) {
      // fallback if offline / server down
      return [
        UserModel(id: 1, name: 'John Doe'),
        UserModel(id: 2, name: 'Jane Smith'),
      ];
    }
  }


  String randomAvatar(int userId) => 'https://i.pravatar.cc/150?img=${(userId % 70) + 1}';

  String? randomMediaUrl(bool isVideo, int seed) {
    if (isVideo) {
      // Sample small MP4 demo
      final videos = [
        'https://sample-videos.com/video321/mp4/480/big_buck_bunny_480p_1mb.mp4',
        'https://sample-videos.com/video321/mp4/480/big_buck_bunny_480p_2mb.mp4',
      ];
      return videos[seed % videos.length];
    } else {
      final w = 600 + seed % 200;
      final h = 600 + seed % 200;
      return 'https://picsum.photos/seed/$seed/$w/$h';
    }
  }

  bool randomIsVideo(int seed) => Random(seed).nextInt(100) < 30; // ~30% videos
}
