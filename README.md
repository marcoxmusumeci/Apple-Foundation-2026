# Ninety

Smart alarm for iPhone and Apple Watch that wakes the user during light sleep, using on-device machine learning.

`SwiftUI` `Core ML` `HealthKit` `Core Motion` `WatchConnectivity` `watchOS` `iOS 17+`

![Ninety on Apple Watch](docs/ninetywatch.png)

## Overview

Traditional alarms ring at a fixed time, regardless of the user's sleep stage. Ninety monitors the last 30 minutes before the requested wake-up time and triggers the alarm at the first transition into light sleep, which reduces sleep inertia. If no suitable phase is detected, a failsafe alarm rings at the exact requested time.

All processing happens on the user's devices. The app uses no servers, no cloud services and no user accounts.

## How It Works

1. **Monitoring window.** Thirty minutes before the wake-up time, the Apple Watch starts collecting heart rate and accelerometer data.
2. **Sleep stage classification.** A Core ML Random Forest classifier processes the sensor data in 30-second epochs and labels each one as Wake, Light, Deep or REM.
3. **Alarm trigger.** The alarm fires when the model detects a transition into light sleep, using progressive haptic feedback. If this does not happen within the window, the failsafe alarm fires at the requested time.

## Features

- Smart wake window with a failsafe alarm at the exact requested time
- On-device sleep stage classification with Core ML
- Heart rate acquisition through HealthKit and 50 Hz accelerometer sampling through Core Motion
- Real-time communication between iPhone and Apple Watch with WatchConnectivity (message relay and background UserInfo transfer)
- Siri and Shortcuts integration through App Intents to set, update and check the alarm
- No network access and no data collection

## Architecture

The Apple Watch handles high-frequency sensor acquisition and forwards the data to the iPhone, which runs the classification model and manages the alarm schedule. The two devices stay in sync through WatchConnectivity.

## Tech Stack

| Area | Technology |
| :--- | :--- |
| UI | SwiftUI |
| Reactive data streams | Combine |
| Machine learning | Core ML (Random Forest classifier) |
| Health data | HealthKit (heart rate) |
| Motion data | Core Motion (accelerometer) |
| Device communication | WatchConnectivity |
| System integration | App Intents, Siri, Shortcuts |

## Requirements

- Xcode 15 or later
- iOS 17.0 or later, iPhone XS or newer
- watchOS 10.0 or later, Apple Watch Series 4 or newer

## Getting Started

1. Clone the repository.
2. Open `Ninety.xcodeproj` in Xcode.
3. Set the Bundle Identifier and the signing Team for both the iOS and watchOS targets.
4. Build and install the app on a physical iPhone and a paired Apple Watch.
5. Grant HealthKit and notification permissions on both devices.
6. Set the wake-up time on the iPhone.

Sensor data and background execution are not available in the simulator, so a physical device is required.

## Contributors

This project was developed by a team of 5 people during Apple Foundation 2026 S1, University of Palermo:

- Marco Musumeci
- Gabriele Faraone
- Giulia Colucci
- Michele Vassallo
- Cristian Spata

## License

This project is licensed under the MIT License. For more details, see the [LICENSE](LICENSE) file.
