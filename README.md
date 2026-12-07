# Dayflow iPhone App

Native iPhone version of the Dayflow task planner, written in Swift and SwiftUI. It lets you add tasks, mark them complete, delete them, and see a live progress count. Tasks are saved on the device with `UserDefaults`.

## Open and run
1. Install Xcode from the Mac App Store.
2. In Xcode, create a new **iOS App** project named `Dayflow`, select **SwiftUI** for the interface and **Swift** for the language.
3. Replace the generated app entry point and `ContentView.swift` with the matching files in `Dayflow/`, and add `TaskItem.swift` to the app target.
4. Select an iPhone simulator (or connect your iPhone), choose a development team under **Signing & Capabilities** if installing to a physical phone, then click **Run ▶**.

Xcode is required to build, sign, and install iPhone apps. This machine currently has Swift command line tools but not the full Xcode app.
