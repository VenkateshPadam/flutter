
Question 20 - Rotate Image Clock (Clockwise & Anticlockwise) using RotationTransition

Files:
- main.dart : Flutter app demonstrating how to rotate an image clockwise and anticlockwise using RotationTransition and AnimationController.

How it works:
- AnimationController drives an Animation<double> that represents the number of turns (1.0 = full clockwise turn).
- For anticlockwise rotation, the tween end is set to -1.0.
- "Toggle Direction" button flips the direction and restarts the rotation.
- "Start/Stop" button controls whether the image is rotating.
- No external packages required.

Notes:
- The example uses Image.network; replace with local asset if preferred.
- The rotation is continuous while the controller is repeating. Adjust the controller duration to control rotation speed.
