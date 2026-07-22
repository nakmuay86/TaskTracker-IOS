//
//  Task.swift
//  TaskTracker
//
//  Created by Eddie on 2026-07-22.
//

import Foundation
import SwiftData

@Model
class Task {
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
    
    init(title: String, isCompleted: Bool = false) {
        self.title = title
        self.isCompleted = isCompleted
    }
}

