# zipagan_mobprog — JustInFeed

In a real newsfeed, not every post has a picture, some posts are just plain text, while others include a photo. If we always put an `Image.asset` widget insidde `newsfeed_card.dart` without checking first, text-only posts would either show a brokewn image error or leave a big blank gap in the card.
`String? imageAsset` (Nullable String): Putting a question mark (`?`) after `String` tells Dart that `imageAsset` is allowed to be `null` (empty). So for my post, which only has text, I can pass `imageAsset: null`. For my classmate's post that has a photo, I pass the file path (`'assets/images/holiday.webp'`).


Lab Activity 2: JustInFeed Enhancements


I find this activity challenging, but I also managed to do it. For the implemented enhancements, it took me a lot of thinking on how I can do it, but here's what I did to manage it:

1. Dynamic NewsFeed and Conditional Image Rendering (`newsfeed_screen.dart`, `newsfeed_card.dart`)
- I built a dynamic list of 10 posts rendered using `ListView.builder` with `NewsFeedCard`.
- I displayed custom profile avatars, author names, post dates, post text, and interactive like counters on every post.
- I used `hasImage` (`imageAsset != null && imageAsset!.trim().isNotEmpty`) so `Image.asset` only renders when a post includes an image path, keeping text-only posts clean without empty image containers.

2. Dynamic AppBar Title (`home_screen.dart`)
- I configured the `AppBar` title to update dynamically based on the active tab index (`JustInFeed`, `Notifications`, `Explore`, and `Profile`).

3. Expanded BottomNavigationBar (`home_screen.dart`)
- I expanded the navigation from 2 tabs to 4 tabs (`Home`, `Notifications`, `Explore`, and `Profile`) using `BottomNavigationBarType.fixed` and `IndexedStack` so the screen state stays saved when switching tabs.

4. Application Rebranding (`main.dart`, `home_screen.dart`, `AndroidManifest.xml`)
- I renamed the application to JustInFeed across the app title, home header, and Android launcher label.

5. Custom Color Palette (`constants.dart`)
- I changed the application's `AppColors` theme to a burgundy and white palette (`burgundy`, `burgundyLight`, `background`, `white`, `grey`, `lightGrey`) and updated opacity calls to `.withValues()`.

6. Dynamic Scrollable Notifications (`notification_screen.dart`, `notification.dart`)
- I implemented a scrollable list of 20 personalized notifications using `ListView.builder` and `NotificationItem`, featuring friend comments and reactions tied to posts in the feed.

It's not easy for me to address all of this because I'm really not into coding, but I think it will help me sooner with my career.

## Lab Activity 3: Discussion

I integrated our reusable widgets from `lib/widgets/` (`PostCard`, `CustomInformation`, `CustomButton`, and `CustomText`) into the screens under `lib/screens/` (`NewsFeedScreen`, `NotificationScreen`, and `ProfileScreen`), all connected through `HomeScreen`. Instead of rewriting the same layout over and over, I reused `PostCard` for both the feed and the profile's Posts tab, used `CustomInformation` for both notifications and the About tab, and built the Photos tab with a `GridView`.

Some problems I ran into and how I fixed them:
1. Red screen error on `TextField` (`MaterialLocalizations`): When I added the comment input box inside `PostCard`, Flutter threw a `No MaterialLocalizations found` error. I fixed this by adding `flutter_localizations` to `pubspec.yaml`, running `flutter pub get`, and wrapping the `TextField` with `Localizations` delegates.
2. "Comment" text wrapping into two lines: The word "Comment" looked cramped and broke into two lines inside the action buttons row. I tightened the button padding, adjusted the font size, and kept the label on a single line so Like, Comment, and Share sit evenly side by side.
3. Mismatched widgets/imports and leftover typos: After resetting and updating screens, a few files still had old imports, unused imports, or extra braces. Cleaning those up and matching the renamed widgets (`PostCard` and `CustomInformation`) got everything compiling cleanly again.