<div align="center">

<img src="icons/icon-192.png" width="96" alt="Cosmic Cowboy app icon">

# Cosmic Cowboy for iPhone

**An iPhone-only app for the Cosmic Cowboy homestead goods line.** Browse the dry mixes, save favorites, read how-to-use tips, and build an order note you can send from the iOS share sheet.

[![Live](https://img.shields.io/badge/Open_on_iPhone-GitHub_Pages-f2c14e?style=flat-square&labelColor=0b1026)](https://bigo47025.github.io/cosmic-cowboy-ios/)
[![SwiftUI](https://img.shields.io/badge/SwiftUI-iOS_17%2B-e8742c?style=flat-square&labelColor=0b1026)](ios/)
[![License](https://img.shields.io/badge/License-MIT-lightgrey?style=flat-square&labelColor=0b1026)](LICENSE)

</div>

This repo holds the same app built two ways:

1. **A native SwiftUI app** in [`ios/`](ios/) that opens in Xcode (iPhone only, iOS 17 or later).
2. **An iPhone web app** at **[bigo47025.github.io/cosmic-cowboy-ios](https://bigo47025.github.io/cosmic-cowboy-ios/)** that you can add to your Home Screen today. It runs full screen and works offline.

| Shop | Mix details | Build an order | About |
| :---: | :---: | :---: | :---: |
| <img src="docs/shop.png" width="200" alt="Shop tab listing pantry mixes"> | <img src="docs/detail.png" width="200" alt="Buttermilk Pancake detail with how-to-use steps"> | <img src="docs/order.png" width="200" alt="Order tab with three items and a note preview"> | <img src="docs/about.png" width="200" alt="About screen"> |

## What it does

- **Catalog** of every Cosmic Cowboy mix: pantry mixes (Buttermilk Biscuit, Country Gravy, Cornbread, Buttermilk Pancake, Cream of Everything, Chicken and Beef Bouillon) and around-the-house blends (laundry powders, scent boosters, fabric softener and simmer pots)
- **Search** and filter by Pantry or House
- **Favorites**: tap the heart on any mix
- **How to use** steps and tips for every mix (general tips; the jar label is the final word)
- **Build an order**: pick a jar size (8, 32 or 64 oz for pantry mixes) and quantity, add your name, a pickup day and notes, then **share the order note** by Messages, Mail or any app through the iOS share sheet. No payments happen in the app.
- **About** screen with jar sizes and pickup in Greendale, Indiana
- Cosmic western look: deep space navy, gold and desert orange, with SF Symbols in the native app

Favorites and orders stay on the phone. There is no account and no server.

## Add the web app to your iPhone

1. Open **[bigo47025.github.io/cosmic-cowboy-ios](https://bigo47025.github.io/cosmic-cowboy-ios/)** in **Safari** on your iPhone.
2. Tap the **Share** button at the bottom of the screen.
3. Scroll down and tap **Add to Home Screen**, then **Add**.

The Cosmic Cowboy icon lands on your Home Screen and opens full screen, even with no signal.

On a computer, Android phone or iPad, the page shows a "made for iPhone" screen with a QR code instead. Scan it with your iPhone camera to open the app.

<img src="docs/desktop-gate.png" width="560" alt="Desktop view: This app is made for iPhone, with a QR code">

## Open the native app in Xcode

You need a Mac with **Xcode 16 or later**.

```bash
git clone https://github.com/Bigo47025/cosmic-cowboy-ios
cd cosmic-cowboy-ios/ios
open CosmicCowboy.xcodeproj
```

1. In Xcode, select the **CosmicCowboy** target, then **Signing & Capabilities**, and pick your **Team** (a free Apple ID works for running on your own phone).
2. If Xcode says the bundle ID is taken, change `io.github.bigo47025.cosmiccowboy` to something unique.
3. Pick an **iPhone simulator** (or your plugged-in iPhone) and press **Run** (⌘R).

The project is iPhone only (`TARGETED_DEVICE_FAMILY = 1`), portrait, dark mode, and targets iOS 17. It uses no third-party packages.

**Prefer XcodeGen?** [`ios/project.yml`](ios/project.yml) describes the same project: `brew install xcodegen && cd ios && xcodegen generate`.

**To ship it on the App Store** you also need a paid Apple Developer Program membership, App Store Connect listing details, and screenshots. Archive with **Product, Archive** and upload from the Organizer.

### Native app files

| File | What it is |
| --- | --- |
| `CosmicCowboyApp.swift` | App entry point |
| `ContentView.swift` | Tab bar: Shop, Favorites, Order, About |
| `Models.swift` | The product catalog |
| `AppStore.swift` | Favorites, order lines and the order note, saved with `UserDefaults` |
| `ShopView.swift`, `ProductDetailView.swift`, `FavoritesView.swift`, `OrderView.swift`, `AboutView.swift` | The screens |
| `Theme.swift` | Colors and shared card and badge views |
| `Assets.xcassets` | App icon, accent color and logo |

## Web app files

| File | What it is |
| --- | --- |
| `index.html` | Page, Apple web-app meta tags and the iPhone-only gate |
| `app.js` | Screens, favorites, order builder and share sheet |
| `products.js` | The product catalog |
| `app.css` | iPhone styling with safe-area insets |
| `sw.js` | Offline cache |
| `manifest.webmanifest`, `icons/` | Home Screen icon and app manifest; the QR code is generated ahead of time, with no outside service |

Run it locally with `python3 -m http.server 8000` and open it with an iPhone user agent (for example Safari's or Chrome's device mode set to an iPhone).

## Notes

Brand marks belong to Cosmic Cowboy. Directions in the app are general tips; always follow the label on your jar.
