# zipagan_mobprog — JustInFeed

## Lab Activity 3: Discussion

I integrated our reusable widgets from `lib/widgets/` (`PostCard`, `CustomInformation`, `CustomButton`, and `CustomText`) into the screens under `lib/screens/` (`NewsFeedScreen`, `NotificationScreen`, and `ProfileScreen`), all connected through `HomeScreen`. Instead of rewriting the same layout over and over, I reused `PostCard` for both the feed and the profile's Posts tab, used `CustomInformation` for both notifications and the About tab, and built the Photos tab with a `GridView`.

Some problems I ran into and how I fixed them:
1. Red screen error on `TextField` (`MaterialLocalizations`): When I added the comment input box inside `PostCard`, Flutter threw a `No MaterialLocalizations found` error. I fixed this by adding `flutter_localizations` to `pubspec.yaml`, running `flutter pub get`, and wrapping the `TextField` with `Localizations` delegates.
2. "Comment" text wrapping into two lines: The word "Comment" looked cramped and broke into two lines inside the action buttons row. I tightened the button padding, adjusted the font size, and kept the label on a single line so Like, Comment, and Share sit evenly side by side.
3. Mismatched widgets/imports and leftover typos: After resetting and updating screens, a few files still had old imports, unused imports, or extra braces. Cleaning those up and matching the renamed widgets (`PostCard` and `CustomInformation`) got everything compiling cleanly again.