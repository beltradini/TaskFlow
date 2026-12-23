//
//  TaskFlowTests.swift
//  TaskFlowTests
//
//  Created by Alejandro Beltrán on 12/12/26.
//

import Testing
@testable import TaskFlow

@MainActor
struct TaskListViewModelTests {

    @Test 
    func addTaskIncreasesTaskCount() {
        let viewModel = TaskListViewModel()

        let task = TaskItem(title: "Test Task", count: "1", description: "This is a test task.", priority: .medium, category: .personal)

        viewModel.addTask(task)

        #expect(viewModel.tasks.count == 1)
        #expect(viewModel.tasks.first?.title == "Test Task")
    }
}
