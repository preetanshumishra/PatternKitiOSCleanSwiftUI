//
//  PatternKitiOSCleanSwiftUIApp.swift
//  PatternKitiOSCleanSwiftUI
//
//  Created by Preetanshu Mishra on 2026-05-28.
//

import SwiftUI

@main
struct PatternKitiOSCleanSwiftUIApp: App {
    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {
            AppCoordinatorView(coordinator: AppCoordinator(container: container))
        }
    }
}
