
Question 18 - Flutter Clock (Updates Every 1 Second)

Approach:
- Use Flutter inbuilt library 'dart:async' for Timer.
- Use Timer.periodic(Duration(seconds:1)) to update time.
- Store current time in DateTime.now() and refresh UI with setState().
- Clock updates every second as required.

Files:
- main.dart
- README.txt
