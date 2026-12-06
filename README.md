<div align="center">

<a href="https://bigo47025.github.io/cosmic-cowboy-ios/"><img src="docs/hero.png" alt="Cosmic Cowboy for iPhone screenshot" width="100%"></a>

# Cosmic Cowboy for iPhone

**Browse the mixes, save favorites and share an order note, as a SwiftUI app or a Home Screen web app.**

<a href="https://bigo47025.github.io/cosmic-cowboy-ios/"><img alt="Live demo" src="https://img.shields.io/badge/Live_demo-open-7c5cbf?style=for-the-badge&logo=githubpages&logoColor=white"></a>
<img alt="Swift" src="https://img.shields.io/badge/Swift-F05138?style=for-the-badge&logo=swift&logoColor=white">
<img alt="SwiftUI" src="https://img.shields.io/badge/SwiftUI-0D96F6?style=for-the-badge&logo=swift&logoColor=white">
<img alt="JavaScript" src="https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black">
<a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/License-MIT-3fb950?style=for-the-badge"></a>

### [Open the live app →](https://bigo47025.github.io/cosmic-cowboy-ios/)

</div>

**An iPhone-only app for the Cosmic Cowboy homestead goods line.** Browse the dry mixes, save favorites, read how-to-use tips, and build an order note you can send from the iOS share sheet.

This repo holds the same app built two ways:

1. **A native SwiftUI app** in [`ios/`](ios/) that opens in Xcode (iPhone only, iOS 17 or later).
2. **An iPhone web app** at **[bigo47025.github.io/cosmic-cowboy-ios](https://bigo47025.github.io/cosmic-cowboy-ios/)** that you can add to your Home Screen today. It runs full screen and works offline.

| Shop | Mix details | Build an order | About |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/shop.png" width="200" alt="Shop tab listing pantry mixes"> | <img src="docs/screenshots/detail.png" width="200" alt="Buttermilk Pancake detail with how-to-use steps"> | <img src="docs/screenshots/order.png" width="200" alt="Order tab with three items and a note preview"> | <img src="docs/screenshots/about.png" width="200" alt="About screen"> |

## Features

- **Catalog** of every Cosmic Cowboy mix: pantry mixes (Buttermilk Biscuit, Country Gravy, Cornbread, Buttermilk Pancake, Cream of Everything, Chicken and Beef Bouillon) and around-the-house blends (laundry powders, scent boosters, fabric softener and simmer pots)
- **Search** and filter by Pantry or House
- **Favorites**: tap the heart on any mix
- **How to use** steps and tips for every mix (general tips; the jar label is the final word)
- **Build an order**: pick a jar size (8, 32 or 64 oz for pantry mixes) and quantity, add your name, a pickup day and notes, then **share the order note** by Messages, Mail or any app through the iOS share sheet. No payments happen in the app.
- **About** screen with jar sizes and pickup in Greendale, Indiana
- Cosmic western look: deep space navy, gold and desert orange, with SF Symbols in the native app

Favorites and orders stay on the phone. There is no account and no server.

## How it works

### Add the web app to your iPhone

1. Open **[bigo47025.github.io/cosmic-cowboy-ios](https://bigo47025.github.io/cosmic-cowboy-ios/)** in **Safari** on your iPhone.
2. Tap the **Share** button at the bottom of the screen.
3. Scroll down and tap **Add to Home Screen**, then **Add**.

The Cosmic Cowboy icon lands on your Home Screen and opens full screen, even with no signal.

On a computer, Android phone or iPad, the page shows a "made for iPhone" screen with a QR code instead. Scan it with your iPhone camera to open the app.

<img src="docs/screenshots/desktop-gate.png" width="560" alt="Desktop view: This app is made for iPhone, with a QR code">

### Open the native app in Xcode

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

#### Native app files

| File | What it is |
| --- | --- |
| `CosmicCowboyApp.swift` | App entry point |
| `ContentView.swift` | Tab bar: Shop, Favorites, Order, About |
| `Models.swift` | The product catalog |
| `AppStore.swift` | Favorites, order lines and the order note, saved with `UserDefaults` |
| `ShopView.swift`, `ProductDetailView.swift`, `FavoritesView.swift`, `OrderView.swift`, `AboutView.swift` | The screens |
| `Theme.swift` | Colors and shared card and badge views |
| `Assets.xcassets` | App icon, accent color and logo |

### Web app files

| File | What it is |
| --- | --- |
| `index.html` | Page, Apple web-app meta tags and the iPhone-only gate |
| `assets/js/app.js` | Screens, favorites, order builder and share sheet |
| `assets/js/products.js` | The product catalog |
| `assets/css/app.css` | iPhone styling with safe-area insets |
| `sw.js` | Offline cache |
| `manifest.webmanifest`, `icons/` | Home Screen icon and app manifest; the QR code is generated ahead of time, with no outside service |

Run it locally with `python3 -m http.server 8000` and open it with an iPhone user agent (for example Safari's or Chrome's device mode set to an iPhone).

## Tech

- Swift
- SwiftUI
- JavaScript
- PWA
- No build step, no framework, no server: static files on GitHub Pages

## Run locally

```sh
git clone https://github.com/Bigo47025/cosmic-cowboy-ios.git
cd cosmic-cowboy-ios
python3 -m http.server 8000   # then open http://localhost:8000
```

## Project structure

```text
cosmic-cowboy-ios/
├── assets/
│   ├── css/  # styles
│   │   └── app.css
│   └── js/  # app code
│       ├── app.js
│       └── products.js
├── docs/
│   ├── screenshots/  # screenshots used in this README
│   │   ├── about.png
│   │   ├── desktop-gate.png
│   │   ├── detail.png
│   │   ├── order.png
│   │   └── shop.png
│   ├── hero.png  # README hero image
│   └── social-preview.png  # 1280×640 link preview image
├── icons/
│   ├── apple-touch-icon.png
│   ├── favicon.png
│   ├── icon-192.png
│   ├── icon-512.png
│   └── qr.svg
├── ios/
│   ├── CosmicCowboy.xcodeproj/  (2 files)
│   ├── CosmicCowboy/
│   │   ├── Assets.xcassets/  (6 files)
│   │   ├── AboutView.swift
│   │   ├── AppStore.swift
│   │   ├── ContentView.swift
│   │   ├── CosmicCowboyApp.swift
│   │   ├── FavoritesView.swift
│   │   ├── Models.swift
│   │   ├── OrderView.swift
│   │   ├── ProductDetailView.swift
│   │   ├── ShopView.swift
│   │   └── Theme.swift
│   └── project.yml
├── index.html  # the page (GitHub Pages serves it from the repo root)
├── LICENSE  # MIT
├── manifest.webmanifest
├── README.md
└── sw.js
```

## Notes and limits

### Notes

Brand marks belong to Cosmic Cowboy. Directions in the app are general tips; always follow the label on your jar.

## License

Released under the [MIT License](LICENSE).
