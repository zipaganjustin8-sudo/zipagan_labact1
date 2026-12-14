# zipagan_mobprog — JustInFeed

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

