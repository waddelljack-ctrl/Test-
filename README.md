# YouTube Studio Wrapper (iOS)

A minimal iOS app that loads **https://studio.youtube.com** inside a `WKWebView`.

Because this is a separate app, its screen time is tracked independently from the official YouTube app by iOS Screen Time / App Limits.

## Requirements
- Xcode 16 or later (supports the most recent iOS versions as of late 2026)
- iOS 17+ 
- Apple ID (free developer account is enough for installing on your own iPhone via Xcode)

## How to build & run on your iPhone

1. Open **Xcode**.
2. File → New → Project → **App**.
3. Product Name: `YouTubeStudioWrapper`  
   Interface: **SwiftUI**  
   Language: **Swift**  
   → Create.
4. Delete the two default files Xcode generated (`ContentView.swift` and the `*App.swift` file).
5. Drag the three files from this folder into the Xcode project navigator:
   - `YouTubeStudioWrapperApp.swift`
   - `ContentView.swift`
   - `Info.plist` (or copy the relevant keys into the existing Info.plist)
6. Select the project in the navigator → **Signing & Capabilities** tab → choose your Team (your Apple ID).
7. Connect your iPhone with a cable, trust the computer if asked, and select your iPhone as the run destination.
8. Press **⌘R** to build and install.
9. On the iPhone, go to Settings → General → VPN & Device Management and trust the developer profile if prompted.
10. Open the new **YT Studio** app and sign in with the Google account that owns your channel.

The app will now appear as its own entry in Screen Time. Time spent inside it will **not** count against the regular YouTube app limit.

## Optional improvements
- Change the display name or add a custom icon in Assets.xcassets.
- To force desktop YouTube Studio layout, uncomment the `customUserAgent` line in `ContentView.swift`.

## Important limitations
- This is for **personal use only** (sideloaded via Xcode). It is not meant for the App Store.
- Some Studio features work better in the official YouTube Studio app or on a computer.
- This does **not** bypass any Screen Time rules that block web content or specifically restrict `studio.youtube.com`. It only makes the usage count under a different app name.

## Files
```
YouTubeStudioWrapper/
├── YouTubeStudioWrapperApp.swift   # @main entry point
├── ContentView.swift               # WKWebView + SwiftUI
└── Info.plist                      # Basic app configuration
```
