# tuazon_mobprog

## Lab Activity 0B: Discussion

Setting up the Flutter development environment, inspecting the initial project structure, and deploying the application to a physical Android device (Samsung SM A176B) involved several configuration, troubleshooting, and verification steps:

* **Environment & SDK Verification:** After configuring the Flutter SDK path in Windows environment variables, I used `flutter doctor` and Android Studio's SDK Manager to verify that the Android SDK Platform-Tools, Build-Tools, Command-line Tools, and required licenses were properly installed.

* **Resolving File-Syncing Conflicts:** Initially, creating the project inside a OneDrive-synced directory caused OneDrive to offload project files (such as `pubspec.yaml`) as cloud-only placeholders, triggering an `"Expected to find project root in current working directory"` error when running `flutter pub add provider`. Moving the workspace to a local directory (`Desktop\tuazon_mobprogAY2627`) resolved the file access conflict.

* **Fixing the Gradle NDK Version Mismatch:** During the initial `assembleDebug` build, Gradle failed because the deprecated `sdkmanager` could not auto-download NDK `28.2.13676358`. Checking the local Android SDK directory revealed that NDK `30.0.16248370` was already installed. I resolved this by explicitly setting `ndkVersion = "30.0.16248370"` inside `android/app/build.gradle.kts`.

* **Physical Device Deployment:** Instead of using a local emulator, I enabled Wireless Debugging on my Android phone (`SM A176B`), verified the connection via `flutter devices`, and selected it in VS Code to build and launch the app directly over Wi-Fi.

* **Application Structure & Execution (`lib/main.dart`):** Reviewing `lib/main.dart` demonstrated how `main()` invokes `runApp(const MainApp())` to mount the root `StatelessWidget`, nesting `MaterialApp`, `Scaffold`, `Center`, and `Text('Hello World!')` to build the widget tree.

* **Runtime Verification:** After launching the build on `SM A176B`, I verified proper execution by monitoring the VS Code Debug Console for clean build output and confirming that `"Hello World!"` rendered accurately on the device screen without runtime errors.

Overall, diagnosing build logs and running the initial widget tree clarified how Flutter interacts with Gradle, the Android SDK/NDK toolchain, and ADB. For future mobile development activities, I will keep workspaces in local, non-cloud-synced directories, verify SDK/NDK versions beforehand, and maintain modular widget structures.


## Lab Activity 1: Discussion

To integrate images into `newsfeed_card.dart` and make them render dynamically depending on whether a post contains an image, I updated the `NewsFeedCard` widget to accept a boolean flag (`hasImage`, defaulting to `false`) along with an optional `imagePath` string parameter (`final String? imagePath`).

Inside the card's `Column` layout, I used conditional rendering (`if (widget.hasImage && widget.imagePath != null)`) to display an `Image.asset` widget wrapped inside a `ClipRRect` (with `fit: BoxFit.cover` and `width: double.infinity` for clean responsive sizing). When `hasImage` is `false` or no `imagePath` is provided, the widget falls back to `const SizedBox.shrink()`, ensuring text-only posts collapse cleanly without leaving empty whitespace.

## Lab Activity 2: Discussion

To manage the 10 dynamic posts and 20 notifications efficiently without repetitive boilerplate code, I separated the data from the UI layout by storing post and notification entries in structured Dart `List>` / `List>` collections and rendering them dynamically using `ListView.builder` (for `NewsFeedScreen`) and `ListView.separated` (for `NotificationScreen`). This lazy-loading approach ensures only visible items are built on screen, improving performance and maintainability.

For the enhancements, I updated `constants.dart` with a custom crimson-and-slate color palette, renamed the app to **AutoHub**, added a third Profile tab to `BottomNavigationBar` alongside `PageView`, and implemented a dynamic `AppBar` title list that updates automatically based on `_selectedIndex`. One challenge was ensuring the 20 notifications scrolled smoothly without RenderFlex overflow errors—unlike the base `Column` layout—and preventing long notification text from overflowing horizontally. I resolved this by switching `NotificationScreen` to `ListView.separated` with built-in `Divider` widgets and wrapping the notification text `Column` inside an `Expanded` widget alongside a `CircleAvatar`.