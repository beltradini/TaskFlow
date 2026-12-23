//
//  TaskListView.swift
//  TaskFlow
//
//  Created by Alejandro Beltrán on 12/22/26.
//

import SwiftUI

struct TaskListView: View {
    
    @State private var viewModel = TaskListViewModel()
    @State private var showingTaskForm = false
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.tasks.isEmpty {
                    ContentUnavailableView(
                        "No tasks",
                        systemImage: "checklist",
                        description: Text("Add your first task")
                    )
                } else {
                    List {
                        ForEach(viewModel.tasks) { task in 
                        TaskRowView(task: task) {
                            viewModel.toggleCompletion(for: task)
                            }
                        }
                        .onDelete(perform: viewModel.deleteTasks)
                    }
                }
            }
            .navigationTitle("TaskFlow")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingTaskForm = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingTaskForm) {
                TaskFormView { task in 
                    viewModel.addTask(task)
                }
            }
        }
    }
}
