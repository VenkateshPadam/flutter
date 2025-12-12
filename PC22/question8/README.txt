
Two-Screen Counter App (Question 8)

Description:
- A Flutter app with two screens. Both screens display the same numeric value.
- Pressing the FloatingActionButton on either screen increases the shared value for both screens.
- Navigation allows switching between the two screens to observe updates.

Approach:
- Use a shared ValueNotifier<int> created in main and passed to both screen widgets.
- Each screen uses ValueListenableBuilder to rebuild when the value changes.
- Both screens include FloatingActionButton to increment the shared value.

How to run:
1. Create a new Flutter project.
2. Replace lib/main.dart with this file.
3. Run `flutter pub get` and `flutter run`.
