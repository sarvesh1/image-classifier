//
//  ContentView.swift
//  image-classifier
//
//  Created by Sarvesh on 9/28/25.
//

import SwiftUI
import YOLO
import AVFoundation

struct ContentView: View {
    @State private var yoloResult: YOLOResult? // Retain state for future use if needed
    @State private var errorMessage: String? // State to capture error messages

    var body: some View {
        YOLOCamera(
            modelPathOrName: "yolo11n-pose", // Updated to use the newly added model file `yolo11n-pose.mlpackage`
            task: .pose, // Specify the Pose Estimation task
            cameraPosition: .back // Use the back camera
        )
        .ignoresSafeArea() // Make the camera view full-screen
        .onAppear {
            // Debugging: Verify the model path
            if let modelURL = Bundle.main.url(forResource: "yolo11n-pose", withExtension: "mlpackage"), FileManager.default.fileExists(atPath: modelURL.path) {
                print("Model file exists at path: \(modelURL.path)")
                // Initialize YOLO with the full model path
                let _ = YOLO(modelURL.path, task: .pose)
            } else {
                print("Debug: Model file does not exist at the expected path.") // Only print if the file is missing
            }
        }
        .overlay {
            if let result = yoloResult {
                PoseOverlayView(keypointsList: result.keypointsList)
            }
            if let errorMessage = errorMessage {
                Text("Error: \(errorMessage)")
                    .foregroundColor(.red)
                    .padding()
            }
        }
    }
}

struct PoseOverlayView: View {
    let keypointsList: [Keypoints] // Updated to use keypointsList from YOLOResult

    var body: some View {
        GeometryReader { geometry in
            ForEach(keypointsList.indices, id: \ .self) { index in
                let keypoints = keypointsList[index]
                ForEach(keypoints.xy.indices, id: \ .self) { pointIndex in
                    let point = keypoints.xy[pointIndex]
                    Circle()
                        .fill(Color.red)
                        .frame(width: 10, height: 10)
                        .position(x: CGFloat(point.x) * geometry.size.width, y: CGFloat(point.y) * geometry.size.height)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
