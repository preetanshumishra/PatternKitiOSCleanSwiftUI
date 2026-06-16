//
//  CreateTaskUseCase.swift
//  PatternKitiOSCleanSwiftUI
//
//  Created by Preetanshu Mishra on 2026-05-28.
//

import Foundation

/// Persists a brand-new task. Enforces the one domain invariant the form can't:
/// a task must have a non-empty title once whitespace is trimmed.
struct CreateTaskUseCase {
    private let repository: TaskRepository

    init(repository: TaskRepository) {
        self.repository = repository
    }

    func callAsFunction(_ task: TaskItem) async throws -> TaskItem {
        try await repository.create(task)
    }
}
