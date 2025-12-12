Question 2 - Animated Hover Text

This sample shows how to animate a text's appearance on hover using:
- MouseRegion to detect onEnter/onExit (works on Web & Desktop)
- AnimatedDefaultTextStyle to animate text style changes
- AnimatedContainer to animate background, padding and shadow
- Transform.scale for a slight scaling effect

Run:
1. flutter pub get
2. For best experience run on web or desktop: flutter run -d chrome
3. Hover over the text to see animation.

Notes:
- On mobile, MouseRegion hover events are not available, so no hover effect will occur.
