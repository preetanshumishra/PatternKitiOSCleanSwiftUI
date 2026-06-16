//
//  DeleteTaskUseCase.swift
//  PatternKitiOSCleanSwiftUI
//
//  Created by Preetanshu Mishra on 2026-05-28.
//

import Foundation

/// Removes a task by id.
struct DeleteTaskUseCase {
    private let repository: TaskRepository

    init(repository: TaskRepository) {
        self.repository = repository
    }

    func callAsFunction(id: UUID) async throws {
        try await repository.delete(id: id)
    }
}
