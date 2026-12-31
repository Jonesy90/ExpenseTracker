//
//  ContentView.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 30/12/2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        ExpensesListView()
            .task {
                do {
                    try Category.insertDefaults(into: modelContext)
                } catch {
                    print("Failed to insert default categories: \(error)")
                }
            }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Category.self, Expense.self], inMemory: true)
}
