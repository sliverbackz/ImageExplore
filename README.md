# ImageExplore

A SwiftUI sample app exploring local and remote image loading, layouts, grids, and content modes.

## Screenshots

| Home (`ContentView`) | Image Grid (`ImageGridView`) | Async Image (`SimpleAsyncImageView`) |
| :---: | :---: | :---: |
| ![Home navigation list](ContentView.png) | ![Dynamic image grid](GridImageView.png) | ![Simple async image](AsyncImageView.png) |

## Demos

The root `ContentView` organizes the demos inside a `NavigationStack` and `List` using reusable `DemoLinkView` rows:

### Local Images
- **Background** ([`BackgroundImageView.swift`](ImageExplore/BackgroundImageView.swift)) — Renders `.imgNature` full-screen with `.scaledToFill()`, `.ignoresSafeArea()`, and configurable `opacity`.
- **Scrolling Images** ([`ScrollingImagesView.swift`](ImageExplore/ScrollingImagesView.swift)) — Vertical `ScrollView` + `LazyVStack` displaying `GeneralImages` with rounded corners, drop shadows, and tap-to-toggle animated title overlays.
- **Images in GridView** ([`ImageGridView.swift`](ImageExplore/ImageGridView.swift)) — Dynamic `LazyVGrid` displaying 48 bundled images (`manyImages`) in square tiles with a `Slider` to adjust the grid from 1 to 6 columns.

### Remote Images
- **Async Image** ([`SimpleAsyncImageView.swift`](ImageExplore/SimpleAsyncImageView.swift)) — Minimal remote image loading with `AsyncImage(url:)` using `imageFromOnline` (`https://picsum.photos/500/600`).
- **Async Image with placeholders** ([`ExploringAsyncImageView.swift`](ImageExplore/ExploringAsyncImageView.swift)) — Phase-aware `AsyncImage` handling `.empty` (`ProgressView`), `.success` (fitted, rounded image), and `.failure` (`ContentUnavailableView`).

### Layout
- **Toggle Fill Fit Image View** ([`ToggleFillFitView.swift`](ImageExplore/ToggleFillFitView.swift)) — Switches between `.fit` (with padding) and `.fill` (edge-to-edge) on tap.

## Project Structure

```text
ImageExplore/
├── ContentView.png
├── GridImageView.png
├── AsyncImageView.png
├── ImageExplore.xcodeproj/
└── ImageExplore/
    ├── ImageExploreApp.swift
    ├── ContentView.swift
    ├── DemoLinkView.swift
    ├── Constants.swift
    ├── BackgroundImageView.swift
    ├── ScrollingImagesView.swift
    ├── ImageGridView.swift
    ├── SimpleAsyncImageView.swift
    ├── ExploringAsyncImageView.swift
    ├── ToggleFillFitView.swift
    └── Assets.xcassets/
```

## Getting Started

1. Open `ImageExplore.xcodeproj` in Xcode (configured with deployment target `27.2` for iOS, macOS, and visionOS, Swift `5.0`).
2. Select the `ImageExplore` scheme and run on a Simulator or device.
3. Ensure an active internet connection when testing the remote `AsyncImage` demos.
