//
//  FocusPlayApp.swift
//  FocusPlay
//
//  Created by Tejas Farera   on 28/04/25.
//

import SwiftUI
import SwiftData

@main
struct FocusPlayApp: App {
    private let sharedModelContainer: ModelContainer = {
        let schema = Schema([User.self, Session.self])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try .init(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(sharedModelContainer)
    }
}
