//
//  ToggleTaskCompletionUseCase.swift
//  PatternKitiOSCleanSwiftUI
//
//  Created by Preetanshu Mishra on 2026-05-28.
//

import Foundation

/// Flips a task's completion state and persists it. In the MVVM pilot this
/// logic lived inside the ViewModel; pulling it into a use case is the
/// concrete payoff of the Clean layering — the rule is now reusable and
/// unit-testable in isolation from any UI.
struct ToggleTaskCompletionUseCase {
    private let repository: TaskRepository

    init(repository: TaskRepository) {
        self.repository = repository
    }

    func callAsFunction(_ task: TaskItem) async throws -> TaskItem {
        var toggled = task
        toggled.isCompleted.toggle()
        toggled.updatedAt = Date()
        return try await repository.update(toggled)
    }
}
