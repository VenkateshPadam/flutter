Flutter Lab - Question 9

Requirements:
- Create a Provider that provides a list of strings and a function to add new strings to the list.
- Display the list in another widget.

How it works:
- `StringListProvider` holds the list and exposes `addItem`.
- Home screen has a TextField + Add button.
- The list is displayed below using ListView, and updates automatically when items are added.

Run:
1. flutter pub get
2. flutter run
