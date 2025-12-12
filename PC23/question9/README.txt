
Updated Routing Demo - Home can pick colors and About can modify & return them

Features added over previous version:
- Home uses an in-app color picker dialog (simple palette) to pick scaffold and AppBar colors.
- When navigating to About, About receives current colors and allows editing them.
- About has a 'Save & Return' button that pops the route with the modified colors; Home receives them and updates its UI.

Files:
- lib/main.dart
- lib/routes.dart
- lib/screens/home_screen.dart
- lib/screens/about_screen.dart
