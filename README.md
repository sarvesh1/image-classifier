# YOLO Image Pose Detection

This project is a **proof of concept** for implementing pose detection using the YOLO model in an iOS application. The app leverages Core ML and SwiftUI to perform real-time pose estimation.

## Features
- Real-time pose detection using the YOLO model.
- Integration with Core ML for on-device inference.
- SwiftUI-based user interface.

## Model
The project uses the `yolo11n-pose.mlpackage` model for pose estimation. Ensure the model is included in the app bundle for proper functionality.

## Purpose
This repository demonstrates the feasibility of using YOLO for pose detection in iOS applications. It is intended for educational and experimental purposes.

## Requirements
- Xcode 14 or later
- iOS 16 or later
- YOLO model in Core ML format (`.mlpackage`)

## Setup
1. Clone the repository:
   ```bash
   git clone https://github.com/sarvesh1/image-classifier.git
   ```
2. Open the project in Xcode.
3. Ensure the `yolo11n-pose.mlpackage` file is added to the app bundle.
4. Build and run the app on a physical device.

## License
This project is licensed under the MIT License. See the LICENSE file for details.