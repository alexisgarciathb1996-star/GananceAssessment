# Ganance iOS Developer Assessment

This project was built as part of the **Ganance iOS Developer Assessment**.  
It simulates connecting to a wearable device over Bluetooth (BLE-like behavior), syncing health data, and displaying the results using **SwiftUI** and **async/await**.

The goal of this project is to demonstrate clean architecture, clear state management, and realistic async workflows — **without using real BLE APIs**.

---

## 🧩 Features

- Simulated device connection with:
  - 2–3 second artificial delay
  - ~20% chance of connection failure
- Mock health data sync:
  - Steps
  - Heart rate
  - Sleep hours
- Clear UI states:
  - Idle
  - Connecting
  - Syncing
  - Success
  - Error with retry
- MVVM architecture
- Async/await–based workflow
- Local caching using `UserDefaults`
- Last sync timestamp display
- Lightweight unit tests

---

## 🏗 Architecture

The app follows **MVVM** with a clear separation of responsibilities:

### Layers

- **View**
  - `HomeScreen.swift`
  - Displays UI and reacts to state changes
- **ViewModel**
  - `DeviceSyncViewModel.swift`
  - Handles async flow, state transitions, and error handling
- **Service Layer**
  - `DeviceConnectionService` protocol
  - `SimulatedDeviceConnectionService` implementation
- **Cache Layer**
  - `HealthDataCache` protocol
  - `UserDefaultsHealthDataCache` implementation
- **Models**
  - `HealthData`

Async logic is implemented using **Swift Concurrency (async/await)** for clarity and realism.

---

## 🔄 Async Flow

1. User taps **Connect**
2. App simulates device connection (`2–3s delay`)
3. Connection may fail (~20% of the time)
4. On success:
   - Mock health data is fetched
   - Data is cached locally
   - UI updates to success state
5. On failure:
   - Error is shown
   - User can retry

---

## 💾 Caching

- Last successful sync is saved using `UserDefaults`
- Cached data is loaded on app launch if available
- UI displays the **last sync timestamp**

---

## 🧪 Tests

The project includes lightweight unit tests covering:
- ViewModel state transitions
- Error handling
- Cache behavior

Tests are intentionally simple and focused on logic rather than UI.

- A lightweight GitHub Actions workflow is included to automatically run unit tests on pull requests and pushes.

---

## 🚀 Running the Project

1. Open `GananceAssessment.xcodeproj`
2. Select an iOS Simulator
3. Run the project (`Cmd + R`)

Minimum requirement:
- Xcode 15+
- iOS 17+

---

## 🔮 How This Would Scale to Real BLE

With real BLE support, this architecture could be extended by:
- Replacing `SimulatedDeviceConnectionService` with a `CoreBluetooth`-based service
- Mapping BLE characteristics to `HealthData`
- Handling background sync and reconnection logic
- Adding persistence beyond `UserDefaults` (e.g. database)

The existing state machine and async flow would remain largely unchanged.

---

## 📝 Notes

- UI design is intentionally minimal; clarity and state handling were prioritized
- The app avoids over-engineering while remaining realistic and extensible

---
