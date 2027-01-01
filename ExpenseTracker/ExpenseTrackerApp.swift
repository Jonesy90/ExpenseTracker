//
//  ExpenseTrackerApp.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 30/12/2026.
//

import SwiftUI
import SwiftData

@main
struct ExpenseTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [Category.self, Expense.self])
                .preferredColorScheme(.light)
        }
    }
}
