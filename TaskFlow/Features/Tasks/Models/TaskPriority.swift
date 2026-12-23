//
//  TaskPriority.swift
//  TaskFlow
//
//  Created by Alejandro Beltrán on 12/12/26.
//

import Foundation

enum TaskPriority: String, CaseIterable, Identifiable {
    case low
    case medium
    case high
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        }
    }
}
