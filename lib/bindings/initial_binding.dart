
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:mini_social_feed_getx/features/feed/data/repositories/post_repository_impl.dart';
import 'package:mini_social_feed_getx/features/feed/domain/repositories/post_repository.dart';
import 'package:mini_social_feed_getx/features/feed/domain/usecases/get_posts_page.dart';
import 'package:mini_social_feed_getx/features/feed/domain/usecases/toggle_like.dart';
import 'package:mini_social_feed_getx/features/feed/presentation/controllers/feed_controller.dart';
import 'package:mini_social_feed_getx/features/feed/data/datasources/post_local_data_source.dart';
import 'package:mini_social_feed_getx/features/feed/data/datasources/post_remote_data_source.dart';
import 'package:mini_social_feed_getx/core/network/api_client.dart';
import 'package:mini_social_feed_getx/features/feed/domain/entities/post.dart';
import 'package:mini_social_feed_getx/features/feed/domain/entities/user.dart';
import 'package:mini_social_feed_getx/features/feed/domain/entities/comment.dart';

class InitialBinding extends Bindings {
  static Future<void> openHiveBoxes() async {
    await Hive.openBox<Post>('posts');
    await Hive.openBox<User>('users');
    await Hive.openBox('likes'); // bool by postId
  }

  static void registerHiveAdapters() {
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(PostAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(UserAdapter());
    if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(CommentAdapter());
  }

  @override
  void dependencies() {
    // Network
    Get.lazyPut<ApiClient>(() => ApiClient());

    // Data sources
    Get.lazyPut<PostRemoteDataSource>(() => PostRemoteDataSource(Get.find()));
    Get.lazyPut<PostLocalDataSource>(() => PostLocalDataSource());

    // Repository
    Get.lazyPut<PostRepository>(() => PostRepositoryImpl(
          remote: Get.find(),
          local: Get.find(),
        ));

    // Use cases
    Get.lazyPut<GetPostsPage>(() => GetPostsPage(Get.find()));
    Get.lazyPut<ToggleLike>(() => ToggleLike(Get.find()));

    // Controller
    Get.put(FeedController(
      getPostsPage: Get.find(),
      toggleLike: Get.find(),
    ));
  }
}
