//
//  TaskRowView.swift
//  TaskFlow
//
//  Created by Alejandro Beltrán on 12/22/26.
//

import SwiftUI

struct TaskRowView: View {
    
    let task: TaskItem
    let onToggle: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            Button(action: onToggle) {
                Image(
                    systemName: task.isCompleted
                    ? "checkmark.circle.fill" : "circle"
                )
                .font(.title2)
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.headline)
                    .strikethrough(task.isCompleted)
                
                if let description = task.description,
                   !description.isEmpty {
                    Text(description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Text("\(task.category.title) \(task.priority.title)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
}
