//
//  TaskCategory.swift
//  TaskFlow
//
//  Created by Alejandro Beltrán on 12/12/26.
//

import Foundation

enum TaskCategory: String, CaseIterable, Identifiable {
    case work
    case personal
    case study
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .work: "Work"
        case .personal: "Personal"
        case .study: "Study"
        }
    }
}
