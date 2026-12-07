# Micro Project Report: Dayflow iPhone Task Planner

## 1. Project overview
Dayflow is a small native iPhone task planner built with Swift and SwiftUI. It provides a single screen for recording daily tasks, marking work complete, and tracking progress.

## 2. Problem statement
A user may need a lightweight way to capture a few immediate tasks and see what remains. The app keeps this workflow direct and easy to use on a phone.

## 3. Objectives
- Build an iPhone application using SwiftUI.
- Add, complete, and delete daily tasks.
- Show a live completion count and progress indicator.
- Preserve the task list between app launches.

## 4. Tools and technologies
- Language: Swift
- UI framework: SwiftUI
- Platform: iOS
- Local persistence: UserDefaults with Codable JSON encoding
- Development environment: Xcode

## 5. Design and implementation
The main screen contains a navy title header, a progress card, task rows, and an add-task form. Each task row has a completion control and a delete control. The `TaskItem` model stores a UUID, title, and completion state. `TaskStore` manages changes and saves the task array locally. `ContentView` renders the interface and forwards user actions to the store.

## 6. Main files
- `DayflowApp.swift`: SwiftUI application entry point and shared store setup.
- `ContentView.swift`: Dashboard layout, task rows, and input interactions.
- `TaskItem.swift`: Codable task model and local task store.

## 7. User workflow
1. Launch Dayflow and view the sample tasks.
2. Type a task and tap **Add task**.
3. Tap the circle to toggle completion.
4. Tap the × control to delete a task.
5. Check the progress card for completed task count.

## 8. Testing checklist
- Launch on an iPhone simulator and inspect the layout.
- Add a task and verify that it appears at the top of the list.
- Submit an empty field and verify no blank task is created.
- Toggle completion and verify the count and progress indicator update.
- Delete a task and verify that it disappears.
- Relaunch and verify saved tasks remain.

## 9. Future improvements
Possible extensions include due dates, reminders, categories, search, and iCloud sync. The current implementation stores data locally on one device.

## 10. Conclusion
Dayflow demonstrates a compact iPhone task-management flow using native SwiftUI controls and simple local persistence. It is suitable as a student micro project and a base for additional features.
