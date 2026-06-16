//
//  AppContainer.swift
//  PatternKitiOSCleanSwiftUI
//
//  Created by Preetanshu Mishra on 2026-05-28.
//
//  Composition root. Builds the Data layer (repository), wires it into the
//  Domain layer (use cases), and hands ViewModels their use cases. This is the
//  only place that knows how the three layers connect.
//

import Foundation

@MainActor
final class AppContainer {
    private let taskRepository: TaskRepository

    // Use cases — the Domain surface the Presentation layer depends on.
    private lazy var fetchTasks = FetchTasksUseCase(repository: taskRepository)
    private lazy var createTask = CreateTaskUseCase(repository: taskRepository)
    private lazy var updateTask = UpdateTaskUseCase(repository: taskRepository)
    private lazy var deleteTask = DeleteTaskUseCase(repository: taskRepository)
    private lazy var toggleTaskCompletion = ToggleTaskCompletionUseCase(repository: taskRepository)

    init(taskRepository: TaskRepository? = nil) {
        self.taskRepository = taskRepository ?? MockTaskRepository()
    }

    func makeTaskListViewModel() -> TaskListViewModel {
        TaskListViewModel(
            fetchTasks: fetchTasks,
            deleteTask: deleteTask,
            toggleTaskCompletion: toggleTaskCompletion
        )
    }

    func makeTaskFormViewModel(mode: TaskFormViewModel.Mode) -> TaskFormViewModel {
        TaskFormViewModel(
            mode: mode,
            createTask: createTask,
            updateTask: updateTask
        )
    }
}
