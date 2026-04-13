# Complex Layout App

Complex Layout App is a Flutter showcase that combines an MVVM architecture with Instagram-inspired UI patterns, nested comment stacks, and story viewers that demonstrate advanced layout control (Stack, Positioned, AspectRatio) plus responsive behavior.

## Features

- **MVVM-powered feed**: `FeedViewModel` supplies stories, posts, and comment expansion state through `Provider`.
- **Stories experience**: `StoryViewer` (PageView with progress indicators) links to a `StoriesSection` that highlights the active story with gradient-bordered avatars.
- **Post cards**: Each card uses `Stack`, `Positioned`, and `AspectRatio` for layered UI, plus rows for actions and `CommentSection` widgets with collapsible replies.
- **Splash + home flow**: A branded splash screen transitions into the feed while keeping the app responsive across screen widths and list scrolling smooth via `RefreshIndicator` and `BouncingScrollPhysics`.
- **Polished theming**: `AppTheme` centralizes colors, typography, and button styles for a cohesive look.

## Architecture

- **`main.dart`** wires `ChangeNotifierProvider` with `FeedViewModel` and selects `SplashScreen` as the entry point.
- **`FeedViewModel`** contains immutable story/post data, tracks which story is active, and toggles comment expansion.
- **Widgets** are grouped under `src/views/widgets` (e.g., `PostCard`, `CommentSection`, `StoryViewer`, `StoriesSection`) while screens live in `src/views/screens`.

## Getting started

1. Ensure Flutter SDK 3.11.4+ is installed and in your `PATH`.
2. Run `flutter pub get` to fetch dependencies (`provider` is used for state management).
3. Launch with `flutter run` (choose your platform).
4. Run `flutter analyze` and `flutter test` to verify static analysis and the widget test that asserts the feed renders after the splash delay.

## Notes

- Assets, fonts, and platform-specific code remain default; customize as needed for your brand.
- The app is intentionally rolling with nested layouts, smooth scrolling, and mock data to focus on UI complexity.
