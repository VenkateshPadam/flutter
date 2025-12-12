Firestore Cards with Left-to-Right Slide Animation

This sample reads documents from Firestore collection "cards".
Each document should have:
  - imageUrl: string (link to image)
  - text: string (accompanying text)

Behavior:
- Cards are displayed in a vertical ListView (scrollable).
- When the list loads, cards appear with a left-to-right slide and fade animation (staggered).

Setup:
1. Configure Firebase for your project (flutterfire configure).
2. Place the generated lib/firebase_options.dart file in this project's lib/ folder.
3. Modify main.dart to initialize with options:
   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
4. Run:
   flutter pub get
   flutter run

Notes:
- The collection name used is 'cards'. Change it in main.dart if your collection name differs.
