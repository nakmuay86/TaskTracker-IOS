//
//  TaskTrackerApp.swift
//  TaskTracker
//
//  Created by Eddie on 2026-07-22.
//

import SwiftUI
import SwiftData

@main
struct TaskTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Task.self)
    }
}
