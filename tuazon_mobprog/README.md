# tuazon_mobprog

## Lab Activity 0: Discussion

Setting up the Flutter development environment and deploying my initial project to a physical Android device (Samsung SM A176B) involved several configuration and troubleshooting steps:

- **Environment & SDK Verification:** After configuring the Flutter SDK path in Windows environment variables, I used `flutter doctor` and Android Studio's SDK Manager to verify that the Android SDK Platform-Tools, Build-Tools, Command-line Tools, and required licenses were properly installed.

- **Resolving File-Syncing Conflicts:** Initially, creating the project inside a OneDrive-synced directory caused OneDrive to offload project files (such as `pubspec.yaml`) as cloud-only placeholders, triggering an `"Expected to find project root in current working directory"` error when running `flutter pub add provider`. Moving the workspace to a local directory (`Desktop\tuazon_mobprogAY2627`) resolved the file access conflict.

- **Fixing the Gradle NDK Version Mismatch:** During the initial `assembleDebug` build, Gradle failed because the deprecated `sdkmanager` could not auto-download NDK `28.2.13676358`. Checking the local Android SDK directory revealed that NDK `30.0.16248370` was already installed. I resolved this by explicitly setting `ndkVersion = "30.0.16248370"` inside `android/app/build.gradle.kts`.

- **Physical Device Deployment:** Instead of using a local emulator, I enabled Wireless Debugging on my Android phone (`SM A176B`), verified the connection via `flutter devices`, and selected it in VS Code to build and launch the app directly over Wi-Fi.

Overall, diagnosing these build logs clarified how Flutter interacts with Gradle, the Android SDK/NDK toolchain, and ADB. For future projects, I will always keep workspaces in local, non-cloud-synced directories and verify SDK/NDK versions beforehand to streamline builds.