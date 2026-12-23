//
//  TaskItem.swift
//  TaskFlow
//
//  Created by Alejandro Beltrán on 12/12/26.
//

import Foundation

struct TaskItem: Identifiable {
    let id: UUID
    var title: String
    var count: String
    var description: String?
    var dueDate: Date?
    var isCompleted: Bool
    var priority: TaskPriority
    var category: TaskCategory
    
    init(
        id: UUID = UUID(),
        title: String,
        count: String,
        description: String? = nil,
        dueDate: Date? = nil,
        isCompleted: Bool = false,
        priority: TaskPriority = .medium,
        category: TaskCategory = .personal
    ) {
        self.id = id
        self.title = title
        self.count = count
        self.description = description
        self.dueDate = dueDate
        self.isCompleted = isCompleted
        self.priority = priority
        self.category = category
    }
}
