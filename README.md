StateDrivenUI

SwiftUI sample project focused on state-driven UI, retry flows, and concurrency control using Swift Concurrency.
This project demonstrates how to properly manage asynchronous operations in a ViewModel, preventing multiple concurrent tasks and handling lifecycle safely.

Purpose

The goal of this project is to practice and demonstrate:

- State-driven UI in SwiftUI
- ViewModel responsibility and separation (MVVM)
- Retry flow handling
- Preventing multiple simultaneous requests
- Task cancellation and lifecycle management
- Safe usage of Swift Concurrency

Architecture
The project follows the MVVM pattern:

- View – renders UI based on state and triggers user actions
- ViewModel – manages state and async operations
- Model – simple entity representation

State transitions:
Idle → Loading → Success / Error

Key Concepts
ViewState pattern
loading
idle
error

The UI reacts to state changes instead of controlling the flow directly.

Concurrency control

The ViewModel:

Cancels previous tasks before starting a new one
Prevents multiple retries while loading

Avoids state updates after deallocation

Retry tapped
→ cancel previous task
→ start new Task
→ update state safely
Lifecycle safety

Tasks are cancelled in deinit to avoid updating state after the ViewModel is released.

Features

- Loading state with ProgressView
- Error state with Retry action
- Simulated async request using Task.sleep
- Prevention of multiple concurrent operations
- Clean MVVM separation

Technologies

SwiftUI
- MVVM
- Swift Concurrency (Task, async/await)
- @MainActor
- ObservableObject
