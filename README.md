# hernandez_mobprog

Monciverse: a Facebook-style social media app built with Flutter and `flutter_screenutil` for Mobile Programming (Lab Activities 1A, 2A, 3A and 4A).

**Student:** Moncito Glenn Hernandez · **Section:** INF248

## Project structure

```
lib/
├── data/
│   └── dummy_data.dart           (posts, notifications, profile, About, photos)
├── models/
│   ├── about_entry.dart          (Lab 3A)
│   ├── notification_item.dart
│   ├── post.dart
│   └── user_profile.dart         (Lab 3A)
├── screens/
│   ├── detail_screen.dart        (Lab 4A)
│   ├── home_screen.dart
│   ├── newsfeed_screen.dart
│   ├── notification_screen.dart
│   └── profile_screen.dart       (Lab 3A)
├── widgets/
│   ├── app_image.dart            (Lab 3A: asset/network image with fallback)
│   ├── custom_button.dart        (Lab 3A)
│   ├── custom_info.dart          (Lab 3A: renamed from notification_card)
│   ├── custom_text.dart
│   ├── post_action_button.dart
│   ├── post_card.dart            (Lab 3A: renamed from newsfeed_card)
│   └── post_image.dart
├── constants.dart
└── main.dart
```

---

# Lab Activity 4A: Interactive Widgets

Branch: `hernandez_laboratory_4A`

## Enhancements

- **Base:** added `detail_screen.dart`, a full view of one post (image, author, date, Like/Comment/Share). Tapping a notification (`CustomInfo`) opens it. `CustomInfo` got an optional `onTap`, so the About tab rows stay non-clickable while notifications navigate.
- **Enhancement 1: Clickable `PostCard`.** Every post card (newsfeed and the profile's Posts tab) opens the same `DetailScreen`, like a notification does. Navigation lives in one place, `DetailScreen.open(context, post)`, which both widgets call.
- **Enhancement 2: Notification icon as image.** Notifications show the user's picture (asset or network). When there is no picture, or the link is broken, they show a person icon instead of initials. `AppAvatar` got a `fallbackIcon` option for this; the detail screen uses it too.
- **Enhancement 3: Like counter on `DetailScreen`.** `DetailScreen` is now a `StatefulWidget`. Every click on the like button calls `setState` and adds 1 to the count; the button turns filled and highlighted once liked.

## Lab Activity 4: Discussion

**How did I make the widgets interactive and reusable?**

- One `DetailScreen` takes a `Post`, and every entry point reuses it. A `NotificationItem` turns into a `Post` with `toPost()`, so notifications and post cards open the exact same screen without duplicate code.
- `DetailScreen.open(context, post)` holds the `Navigator.push` call. `PostCard` and `NotificationScreen` both call it, so changing the transition later is a one-line edit.
- `CustomInfo` takes an `onTap` callback instead of building the route itself. The notification screen passes navigation; the About tab passes nothing, so those rows are not clickable.
- The like count is state that changes on screen, so the detail screen became a `StatefulWidget`. The count starts from `post.numOfLikes` and goes up by one on each click with `setState`.

**Challenges and how I addressed them**

- *Tapping a notification printed "ListTile background color or ink splashes may be invisible".* The unread highlight was a colored `Container` around the `ListTile`, which hides the ripple. I swapped it for a `Material` with the same color.
- *Making the whole post card clickable without losing the rounded corners.* I wrapped the card content in an `InkWell` and set `clipBehavior: Clip.antiAlias` on the `Card`, so the ripple stays inside the card.
- *Notifications had no picture or like count to show on the detail screen.* I added `imagePath` and `numOfLikes` to `NotificationItem` and filled them in the dummy data.
- *The widget test tapped the Profile tab by its person icon,* but notifications now show person icons too. I scoped the finder to the `BottomNavigationBar`, and added tests for opening the detail screen and the like counter (7 tests pass).

## Output (Lab 4A)

| Before: Notifications | Before: tap post (nothing) | Before: Like x3 (stays 3000) |
| --- | --- | --- |
| ![](screenshots/lab4a/before_notif.png) | ![](screenshots/lab4a/before_feed_tap.png) | ![](screenshots/lab4a/before_detail_liked.png) |

| After: Notifications (person icon) | After: tap post opens detail | After: Like x3 (3003) |
| --- | --- | --- |
| ![](screenshots/lab4a/after_notif.png) | ![](screenshots/lab4a/after_feed_tap.png) | ![](screenshots/lab4a/after_detail_liked.png) |

---

# Lab Activity 3A: Layout Widgets

Branch: `hernandez_laboratory_3A`

## Enhancements

- **Base:** added `profile_screen.dart` and `custom_button.dart`, renamed `newsfeed_card` to `post_card` and `notification_card` to `custom_info`. The profile has a cover photo, profile picture, name, followers, Follow/Message buttons and Posts/About/Photos tabs.
- **Enhancement 1: My name and asset/network images with fallback.** The profile shows **Moncito Glenn Hernandez**. A new `AppImage` widget loads an image from an asset path or a URL from the same field. When the value is empty, or the network image fails, it shows a fallback (initials for avatars, the crossed placeholder for post images). The newsfeed and notifications use it for every avatar and post image.
- **Enhancement 2: Followers and following.** 2.4K followers and 487 following, from the `UserProfile` model. The Follow button switches to "Following" and adds 1 to the follower count.
- **Enhancement 3: Wall posts with `post_card`.** The Posts tab reuses `PostCard` (formerly `newsfeed_card`) with a `ListView.builder` over my own posts.
- **Enhancement 4: About tab.** Intro plus info rows (name, school, section, GitHub, and more), built by reusing `CustomInfo` (formerly `notification_card`).
- **Enhancement 5: Photos tab with `GridView`.** `GridView.builder` with a 3-column `SliverGridDelegateWithFixedCrossAxisCount`, mixing asset and network photos; a broken link shows a fallback tile.

## Lab Activity 3: Discussion

**How did I integrate the widgets into another screen?**

I built the cards as reusable widgets that only take data through their constructors, so another screen can use them without copying code:

- `PostCard` (renamed from `newsfeed_card`) takes one `Post`. The newsfeed uses it for all posts, and the profile's Posts tab uses the exact same widget for my wall posts. The only difference is which list each screen passes in.
- `CustomInfo` (renamed from `notification_card`) no longer depends on the notification model. It takes plain fields (`title`, `subtitle`, `description`, `footer`, `imagePath` or `icon`). The notification screen maps each notification into it, and the About tab uses it with an icon instead of an avatar. One widget, two screens.
- `CustomButton` is used for both Follow (filled) and Message (outlined) with a `filled` flag and an optional icon.
- `AppImage` / `AppAvatar` are used by every screen that shows a picture: post images, avatars, notification avatars, the cover photo and the photo grid.

The profile itself is a `DefaultTabController` with a `NestedScrollView`: the cover, avatar, name, counts and buttons are the header, the `TabBar` is a pinned `SliverPersistentHeader`, and the `TabBarView` holds the three tabs. It is the third page of the home `PageView`, and the AppBar title changes to the profile name on that tab.

**Challenges and how I addressed them**

- *Renaming `newsfeed_card` and `notification_card` broke imports in several screens.* I renamed the files with `git mv`, then updated every import and class name, and ran `flutter analyze` until it reported no issues.
- *`notification_card` was tied to the notification model,* so it could not be reused for the About tab. I changed it to accept simple fields and moved the mapping into `notification_screen.dart`.
- *Asset and network images need different widgets (`Image.asset` vs `Image.network`), and an empty or broken value crashes or shows an error box.* `AppImage` checks whether the path starts with `http`, picks the right widget, and uses `errorBuilder` plus an empty-value check to show a fallback. `AppAvatar` shows the person's initials as its fallback.
- *The profile header, a tab bar and scrolling tab contents together.* A plain `Column` with a `TabBarView` overflowed. `NestedScrollView` with a pinned tab bar lets the header scroll away while the tabs stay visible.
- *The widget test could not find the tabs on the small default test screen, and the counts row overflowed with the wide test font.* I gave the test a phone-sized viewport and made the long texts in `PostCard` and `PostActionButton` flexible with ellipsis, so they also fit on narrow phones.

## Output (Lab 3A)

| Before: Posts | Before: About | Before: Photos |
| --- | --- | --- |
| ![](screenshots/lab3a/before_profile_posts.png) | ![](screenshots/lab3a/before_profile_about.png) | ![](screenshots/lab3a/before_profile_photos.png) |

| After: Posts | After: About | After: Photos |
| --- | --- | --- |
| ![](screenshots/lab3a/after_profile_posts.png) | ![](screenshots/lab3a/after_profile_about.png) | ![](screenshots/lab3a/after_profile_photos.png) |

| After: newsfeed (network image, initials fallback) | After: notifications (asset, network, fallback) |
| --- | --- |
| ![](screenshots/lab3a/after_feed2.png) | ![](screenshots/lab3a/after_notif.png) |

---

# Lab Activity 2A: List Widgets

## Enhancements

- **General:** 10 posts and 20 notifications, kept in `lib/data/dummy_data.dart` and shown with `ListView.builder` / `ListView.separated`.
- **Enhancement 1: Dynamic posts.** Each post is a `Post` object with its own likes, comments and shares (big numbers shortened, like `3K`), its own date (shown as `12m`, `2h`, `1d` or `November 3, 2026`), and one of three image states: a real image (`imagePath`), an empty placeholder (`hasPlaceholder: true`), or no image at all.
- **Enhancement 2: Dynamic AppBar title.** The title follows the selected tab: `Monciverse`, `Notifications` or `Profile`.
- **Enhancement 3: More BottomNavigationBar items.** Added a third item, Profile, with its own `ProfileScreen`.
- **Enhancement 4: App name.** The app is now called **Monciverse** (`appName` in `constants.dart`, the `MaterialApp` title and the Android launcher label).
- **Enhancement 5: Color palette.** `constants.dart` now uses the palette `#1B1931`, `#44174E`, `#662249`, `#A34054`, `#ED9E59`, `#E9BCB9` and imports `package:material_ui/material_ui.dart`.

## Lab Activity 2: Discussion

**How did I manage the posts and the notifications efficiently?**

Instead of writing ten `NewsFeedCard(...)` and twenty `NotificationCard(...)` widgets by hand inside the screens, I separated the data from the UI. I made two small model classes, `Post` and `NotificationItem` (in `lib/models/`), and put all the sample data in one file, `lib/data/dummy_data.dart`, as two lists. The screens only loop over those lists:

```dart
ListView.builder(
  itemCount: posts.length,
  itemBuilder: (context, index) => NewsFeedCard(post: posts[index]),
);
```

`ListView.builder` only builds the cards that are visible on the screen, so scrolling stays smooth even with many posts. Adding a new post or notification is now just adding one entry to the list; the screen and card code do not change. The notification screen works the same way with `ListView.separated`, which also adds a divider between items, and unread notifications get a light highlight.

**How did I accomplish the enhancements?**

1. **Dynamic posts:** `NewsFeedCard` now receives a whole `Post` instead of separate fields. The counts come from `numOfLikes`, `numOfComments` and `numOfShares`, formatted by `formatCount()` (and singular/plural labels like "1 Share"). Every post has a real `DateTime`, and `formatDate()` turns it into Facebook-style text, so the dates stay correct relative to today. For the image, the card checks `imagePath` first, then `hasPlaceholder`:
   ```dart
   if (post.imagePath != null)
     PostImage(imagePath: post.imagePath!)
   else if (post.hasPlaceholder)
     const PostImagePlaceholder(),
   ```
   `PostImagePlaceholder` draws the empty crossed box with a `CustomPainter`.
2. **Dynamic AppBar title:** `HomeScreen` keeps a list of titles and shows `_titles[_selectedIndex]`. `_selectedIndex` changes both when a tab is tapped and when the user swipes the `PageView`, so the title always matches the page.
3. **More navigation items:** I added a Profile `BottomNavigationBarItem` and a `ProfileScreen` as the third page of the `PageView`.
4. **App name:** one `appName` constant is used everywhere, so the name is changed in one place.
5. **Color palette:** all colors live in `constants.dart`, so the widgets use names like `fbPrimary` and `fbDarkPrimary` instead of hard-coded hex values.

**Challenges and how I addressed them**

- *The AppBar title did not change when swiping between pages.* Updating `_selectedIndex` only on tap was not enough, so I also update it in `onPageChanged`.
- *Hard-coded dates looked fake and never changed.* I replaced the date strings with `DateTime` values and a `formatDate()` helper.
- *Three different image states in one card.* A single `hasImage` flag could not express "placeholder", so the `Post` model has both `imagePath` and `hasPlaceholder`, and the card checks them in order.
- *`package:flutter/material.dart` is deprecated in the newer Flutter version.* I switched the imports to `package:material_ui/material_ui.dart`, as in the given `constants.dart` snippet.
- *Widget test looked for "Notifications" twice* (the AppBar title and the hidden bottom-nav label). I scoped the test to the `AppBar`.

## Output (Lab 2A)

| Before: newsfeed | Before: notifications |
| --- | --- |
| ![](screenshots/lab2a/before_feed.png) | ![](screenshots/lab2a/before_notif.png) |

| After: newsfeed | After: placeholder posts | After: notifications | After: profile |
| --- | --- | --- | --- |
| ![](screenshots/lab2a/after_feed.png) | ![](screenshots/lab2a/after_feed3.png) | ![](screenshots/lab2a/after_notif.png) | ![](screenshots/lab2a/after_profile.png) |

---

# Lab Activity 1A: File Structuring | Design Pattern


## Enhancements

1. **Image widget for post images.** `PostImage` (`lib/widgets/post_image.dart`) wraps `Image.asset` with rounded corners, full width, a fixed height and `BoxFit.cover`.
2. **Avatar image for the user profile.** The generic person icon was replaced with a `CircleAvatar` that uses an `AssetImage`, both in the post header and the comment box.
3. **Widget-based Like, Comment and Share buttons.** `PostActionButton` (`lib/widgets/post_action_button.dart`) takes an icon, a label and an `onPressed` callback, so all three buttons share one widget.

## Lab Activity 1: Discussion

*(Written for Lab 1A. In Lab 2A the same idea moved into the `Post` model.)*

**How did I integrate the image into `newsfeed_card.dart` and make it dynamic, whether it has an image or not?**

I did not put the `Image.asset` code directly inside the card. Instead, I created a separate reusable widget called `PostImage` in `lib/widgets/post_image.dart`. It receives an `imagePath` and displays the image using `Image.asset`, wrapped in a `ClipRRect` for rounded corners, with `width: double.infinity`, a fixed height and `BoxFit.cover` so every post image has the same size and look.

To make it dynamic, `NewsFeedCard` has an optional (nullable) parameter `String? imagePath`. Each post in `newsfeed_screen.dart` decides for itself whether it has an image:

```dart
NewsFeedCard(
  userName: 'Steve Rogers',
  postContent: 'I can do this all day! #AvengersAssemble',
  date: '2 hours ago',
  numOfLikes: 10,
), // no imagePath, so no image

NewsFeedCard(
  userName: 'Tony Stark',
  postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
  date: 'December 1, 2023',
  numOfLikes: 3000,
  imagePath: 'assets/images/iron_man.jpg',
), // has an image
```

Inside the card, a getter checks if a path was given, and a collection `if` adds the image to the `Column` only when it exists:

```dart
bool get hasImage => imagePath != null;
...
if (hasImage) PostImage(imagePath: imagePath!),
```

So a text-only post (Steve Rogers) shows no empty space for an image, while a post with an image (Tony Stark) shows it. Any new post can show any picture just by passing a different `imagePath`, without changing the card's code. The same idea is used for the profile picture through the `avatarPath` parameter.

## Output (Lab 1A)

| Before enhancement | After enhancement | After (post with image) |
| --- | --- | --- |
| ![Before](screenshots/before.png) | ![After](screenshots/after.png) | ![After, image post](screenshots/after_image_post.png) |

## Run

```bash
flutter pub get
flutter run
```
