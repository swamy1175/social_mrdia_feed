
# Mini Social Feed (GetX + Clean Architecture)

A 1-day practical challenge implementation of a mini social feed with:
- Infinite scrolling
- Image & video posts
- Like/Comment actions with optimistic UI
- Offline cache of posts & media (Hive + Cache Manager)
- Autoplay/pause videos based on visibility
- Pull to refresh, Dark mode
- Connectivity-aware UI
- Profile page on avatar/name tap

## Run

```bash
flutter pub get
flutter run
```

If you created a fresh empty project, replace its `lib/` and `pubspec.yaml` with these, then run `flutter pub get` again.

## Packages
GetX, Dio, Hive, CachedNetworkImage, Flutter Cache Manager, Video Player, Visibility Detector, Connectivity Plus, Timeago.

## Data Sources
- Posts from jsonplaceholder (`/posts`), users from `/users`.
- Images from `picsum.photos`.
- Sample video URLs are static demo links. Videos are cached locally before playback.

## Architecture
Clean Architecture with GetX:
- **data** (models, datasources, repositories)
- **domain** (entities, repositories, usecases)
- **presentation** (controllers, pages, widgets)
- **core** (network, error handling, utilities)
