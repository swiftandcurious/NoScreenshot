# NoScreenshotSliderControl 🔒✨
_Protect sensitive UI content in SwiftUI_

**NoScreenshotSliderControl** is a small SwiftUI learning project that demonstrates how to protect sensitive user interface content from appearing in screenshots and screen recordings.

The app builds on a simple slider-controlled circle and enhances it with a secure rendering technique used in real-world apps that handle confidential information.

---

## ✨ What this project demonstrates

This project shows how to:

- Protect SwiftUI views from appearing in screenshots
- Use UIKit’s secure rendering mechanism inside SwiftUI
- Bridge SwiftUI and UIKit using interoperability tools
- Apply conditional view modifiers cleanly and safely
- Understand how SwiftUI view composition and modifier order affect rendering

When protection is enabled, the app’s visible content remains fully usable — but screenshots will show a safe fallback message instead.

---

## 🧠 Why this matters

Many apps display sensitive or personal information, such as:

- financial data    
- health information
- private messages
- authentication screens

Protecting this content helps prevent accidental sharing and improves user trust.

Apple does not provide a dedicated SwiftUI modifier to block screenshots. However, iOS includes a secure rendering mechanism originally designed for password fields. This project demonstrates how to apply that mechanism to your own SwiftUI views.

This is a practical and widely used technique that helps you better understand how SwiftUI and UIKit work together.

---

## 📱 Requirements

- iOS 17 or later (recommended)
- Xcode 15 or later
- SwiftUI

The app works on both Simulator and real devices. For best testing results, use a real device when taking screenshots.

---

## 🚀 Getting started

1. Clone the repository:
```bash
git clone https://github.com/swiftandcurious/NoScreenshotSliderControl.git
```
2. 2. Open the project in Xcode `NoScreenshotSliderControl.xcodeproj`
3. 3. Select your iPhone or Simulator as the run destination.
4. Run the app.
5. Enable **Screenshot protected** in the app and take a screenshot to observe the behavior.

## 📚 Part of a code-along series

This project is part of the **swiftandcurious** newsletter and code-along series, where we build small, meaningful apps while learning Apple frameworks step by step.  

👉 Learn more at: **https://swiftandcurious.com**

---

Happy coding!

**Stay hungry. Stay foolish.**

— _Steve Jobs_

## 👩‍💻 About the Creator

This project is part of the [swiftandcurious](https://swiftandcurious.com) initiative — inspiring and empowering self-taught developers to explore Swift, step by step.

Created by [Karina Schreiber](https://swiftandcurious.com), a hobby app developer and curious mind.

Follow along for more code-alongs and tutorials:

- https://swiftandcurious.com
- https://github.com/swiftandcurious
- https://twitter.com/swiftandcurious