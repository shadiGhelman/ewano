# Shop App - EBCOM's Technical Assessment

The app features a dynamic, data-driven home page and a robust search experience with local history persistence.

## 📋 Requirement Compliance Report

| Requirement | Status | Implementation Details |
| :--- | :---: | :--- |
| **Data Source (JSON API)** | ✅ | Fetched via `NetworkService` using `Async/Await`. |
| **Dynamic Home Sections** | ✅ | Ordered based on JSON `sections` array. |
| **Category Section** | ✅ | Horizontal scrolling with long title handling. |
| **Banner Section** | ✅ | Dynamic height based on image ratio. |
| **Shop Section** | ✅ | 4-column grid layout. |
| **FixedBanner Section** | ✅ | Smart layout (1, 2, 3, or 4 items) using `FixedBannerCollectionViewCell`. |
| **FAQ (Accordion)** | ✅ | Implemented at bottom with single-open logic. |
| **Search Functionality** | ✅ | Debounced (0.3s) filtering (min 3 chars) by title and tags. |
| **Search History** | ✅ | Persistent storage using **SwiftData**. |
| **RTL Support** | ✅ | Configured for Persian (Lari) with RTL layout. |

## 🚀 Key Features

- **Compositional Layout**: Advanced UI layout for complex sections on the Home page.
- **SwiftUI Integration**: The Search feature is built using SwiftUI, integrated into the UIKit project.
- **Generic Network Layer**: Protocol-oriented networking with full Swift Concurrency support.
- **Reactive UI**: State management powered by Combine.

## 🛠 Tech Stack

- **Language**: Swift 6
- **UI Frameworks**: UIKit (Compositional Layout) & SwiftUI
- **Persistence**: SwiftData
- **Networking**: URLSession with Async/Await
- **Image Loading**: Kingfisher
- **Unit Testing**: XCTest

## 📂 Project Structure

- `Core/`: Network and Database management.
- `Features/Home/`: Home page ViewControllers, ViewModels, and Layout logic.
- `Features/Search/`: Search functionality, SwiftUI views, and SwiftData models.
- `Resources/`: Theme, Localization, and Fonts.
