//
//  TaskListViewModel.swift
//  TaskFlow
//
//  Created by Alejandro Beltrán on 12/12/26.
//

import SwiftUI
import Foundation

final class TaskListViewModel {
    
    private(set) var tasks: [TaskItem] = []
    
    func addTask(_ task: TaskItem) {
        print("Adding task: \(task.title)")
        tasks.append(task)
        print("Total tasks: \(tasks.count)")
    }
    
    func toggleCompletion(for task: TaskItem) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }
        ) else {
            return
        }
        
        tasks[index].isCompleted.toggle()
    }
    
    func deleteTasks(at offsets: IndexSet) {
        for index in offsets.sorted(by: >) {
            tasks.remove(at: index)
        }
    }
}
