//
//  FetchTasksUseCase.swift
//  PatternKitiOSCleanSwiftUI
//
//  Created by Preetanshu Mishra on 2026-05-28.
//

import Foundation

/// Loads every task from the repository. The use case is the only thing the
/// list ViewModel knows about — it never touches the repository directly.
struct FetchTasksUseCase {
    private let repository: TaskRepository

    init(repository: TaskRepository) {
        self.repository = repository
    }

    func callAsFunction() async throws -> [TaskItem] {
        try await repository.fetchAll()
    }
}
