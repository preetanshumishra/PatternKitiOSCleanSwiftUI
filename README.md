# PatternKit — Clean Architecture + Coordinator (SwiftUI)

Part of **PatternKit**, a side-by-side reference codebase where the same small **Tasks** CRUD app is implemented once per architecture pattern across iOS and Android. Every module ships identical behaviour — the same domain model, the same three screens, the same mock data layer — so the only thing that varies is the architecture itself.

This module is the **Clean Architecture** flavour on **SwiftUI**. It keeps MVVM in the presentation layer but interposes a **domain layer of use cases** between the view models and the data layer: view models depend on use cases, use cases depend on the `TaskRepository` protocol, and only the data layer knows the concrete implementation. The trade-off versus plain MVVM — more types and indirection in exchange for sharper boundaries and testability — is exactly what this module exists to make visible. Navigation is likewise pulled out of the views into a **Coordinator** (`AppCoordinator`), keeping the presentation layer focused on state and leaving flow decisions in one place.

## Stack

- **Language:** Swift
- **UI:** SwiftUI
- **Architecture:** Clean Architecture (Domain / Data / Presentation) with MVVM presentation + Coordinator
- **DI:** Manual constructor injection (`AppContainer`)
- **Navigation:** Coordinator (`AppCoordinator` + `AppCoordinatorView`)
- **Deployment target:** iOS 17.0 minimum (built against the iOS 26.5 SDK)
- **Bundle ID:** `com.preetanshumishra.PatternKitiOSCleanSwiftUI`

## The Tasks feature

A single-user task list. One entity (`TaskItem`: title, optional notes, optional due date, priority, completion). Three screens:

1. **List** — filter (All / Active / Completed), sort by due date or priority, swipe-to-delete, `+` to create.
2. **Detail** — read-only fields, toggle completion, edit, delete.
3. **Form** — create or edit (mode-driven), title validation (≤ 80 chars), due-date validation (not in the past), 600 ms mock async save.

Data comes from `MockTaskRepository` — an in-memory store seeded with ~12 tasks, with configurable artificial latency and failure rate. No real network, no local persistence — intentionally, so the architecture stays the focus.

## The domain layer (what makes this "Clean")

Five single-responsibility use cases sit between the presentation and data layers:

- `FetchTasksUseCase`, `CreateTaskUseCase`, `UpdateTaskUseCase`, `DeleteTaskUseCase`, `ToggleTaskCompletionUseCase`

Each depends only on the `TaskRepository` protocol (declared in `Domain/`). View models compose use cases rather than touching the repository directly — the one structural difference from the plain-MVVM module.

## Dependency injection

Manual constructor-based DI, no third-party container. `AppContainer` builds the repository, wires it into the use cases, and injects those into the view models.

## Navigation (Coordinator)

`AppCoordinator` is an `ObservableObject` that owns the navigation state — the pushed `path` and the presented `sheet` route — plus the shared list view model. Views call semantic intents (`showDetail`, `presentCreate`, `presentEdit`, `popToList`) and never touch `NavigationStack` or `.sheet` directly. `AppCoordinatorView` hosts the single `NavigationStack(path:)` and `.sheet(item:)`, mapping each route to its screen in one place — so flow decisions sit in one testable object rather than being scattered across the presentation layer.

## Project layout

```
PatternKitiOSCleanSwiftUI/
├── Domain/
│   ├── TaskItem, Priority, TaskFilter, TaskSort
│   ├── TaskRepository.swift          # protocol
│   └── UseCases/                      # five use cases
├── Data/          # MockTaskRepository, seed data
├── DI/            # AppContainer
├── Coordinator/   # AppCoordinator + AppCoordinatorView
├── Presentation/
│   ├── List/      # TaskListView + TaskListViewModel
│   ├── Detail/    # TaskDetailView
│   └── Form/      # TaskFormView + TaskFormViewModel
└── PatternKitiOSCleanSwiftUIApp.swift
```

## Build & run

Open `PatternKitiOSCleanSwiftUI.xcodeproj` in Xcode, then ⌘R to build and run (⌘U for tests). SwiftUI previews are available on the view files.
