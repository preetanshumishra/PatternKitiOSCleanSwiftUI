//
//  UpdateTaskUseCase.swift
//  PatternKitiOSCleanSwiftUI
//
//  Created by Preetanshu Mishra on 2026-05-28.
//

import Foundation

/// Saves edits to an existing task. Stamps `updatedAt` here so the rule lives
/// in the domain, not scattered across ViewModels.
struct UpdateTaskUseCase {
    private let repository: TaskRepository

    init(repository: TaskRepository) {
        self.repository = repository
    }

    func callAsFunction(_ task: TaskItem) async throws -> TaskItem {
        var edited = task
        edited.updatedAt = Date()
        return try await repository.update(edited)
    }
}
