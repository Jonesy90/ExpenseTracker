//
//  ExpensesList.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 30/12/2026.
//

import SwiftUI
import SwiftData

struct ExpenseRow: View {
    var expense: Expense
    
    // Scales a property wrapper that scales numeric values based on the accessibility settings of the users phone.
    @ScaledMetric var imageWidth = 25
    
    var body: some View {
        HStack {
            Image(systemName: expense.category?.symbol ?? Category.uncategorisedCategory.symbol)
                .frame(width: imageWidth)
                .foregroundStyle(expense.category?.displayColour ?? Color.secondary)
            
            Text(expense.note)
            Spacer()
            Text(expense.amount, format: .currency(code: "GBP"))
        }
    }
}

struct ExpensesListView: View {
    @Environment(\.modelContext) private var modelContext
    
    @State private var isShowingAddEditExpenseView: Bool = false
    @State private var isShowingAddCategoryView: Bool = false
    
    
    /// Loads Expenses and sorts them by date.
    @Query(sort: \Expense.date, order: .reverse) private var expenses: [Expense]
    
    /// Groups expenses by calendar day and returns the groups in date order.
    var expensesByDateSorted: [(date: Date, items: [Expense])] {
        Dictionary(grouping: expenses) {
            Calendar.current.startOfDay(for: $0.date)
        }
        .sorted { $0.key > $1.key }
        .map { (date: $0.key, items: $0.value)}
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(expensesByDateSorted, id: \.date) { section in
                    Section(header: Text(section.date.formatted(date: .abbreviated, time: .omitted))) {
                        ForEach(section.items) { expense in
                            NavigationLink(value: expense) {
                                ExpenseRow(expense: expense)
                            }
                        }
                        .onDelete { indexSet in
                            for index in indexSet {
                                let expense = section.items[index]
                                modelContext.delete(expense)
                            }
                        }
                    }
                }
            }
            .overlay {
                // Shown on top of the (empty) list when there are no saved expenses,
                // so the title and + button stay visible.
                if expenses.isEmpty {
                    ContentUnavailableView {
                        Label("No Expenses", systemImage: "receipt")
                    } description: {
                        Text("Tap + to add your first expense.")
                    }
                }
            }
            .navigationTitle("Expense Tracker")
            .sheet(isPresented: $isShowingAddEditExpenseView) {
                NavigationStack {
                    AddEditExpenseView()
                }
            }
            .navigationDestination(for: Expense.self, destination: { expense in
                AddEditExpenseView(expense: expense)
            })
            .sheet(isPresented: $isShowingAddCategoryView, content: {
                NavigationStack {
                    CategoryListView()
                }
            })
            .navigationDestination(for: Category.self, destination: { category in
                NavigationStack {
                    CategoryListView()
                }
            })
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button {
                        isShowingAddEditExpenseView.toggle()
                    } label: {
                        Label("New Expense", systemImage: "plus")
                    }
                }
                
                ToolbarItem {
                    Button {
                        isShowingAddCategoryView.toggle()
                    } label: {
                        Label("New Category", systemImage: "folder.badge.plus")
                    }
                }
            }
        }
    }
}

#Preview("With Expenses") {
    // Build the in-memory container ourselves so we can insert sample data before showing the view.
    let container: ModelContainer
    do {
        container = try ModelContainer(
            for: Category.self, Expense.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
    } catch {
        fatalError("Failed to create preview container: \(error)")
    }
    
    let categories = Category.defaults()
    categories.forEach { container.mainContext.insert($0) }
    
    let oneDay: TimeInterval = 60 * 60 * 24
    let sampleExpenses = [
        // Two expenses on the same day, to check they share a section.
        Expense(amount: 4.50, date: .now, note: "Coffee", category: categories[0]),
        Expense(amount: 12.00, date: .now.addingTimeInterval(-60 * 60), note: "Lunch", category: categories[0]),
        Expense(amount: 2.80, date: .now.addingTimeInterval(-oneDay), note: "Bus fare", category: categories[1]),
        Expense(amount: 65.00, date: .now.addingTimeInterval(-oneDay * 3), note: "Electricity", category: categories[2]),
        // An uncategorised expense, which Phase 4 says to handle everywhere.
        Expense(amount: 9.99, date: .now.addingTimeInterval(-oneDay * 3), note: "Miscellaneous")
    ]
    sampleExpenses.forEach { container.mainContext.insert($0) }
    
    // An explicit `return` is needed because the statements above aren't views.
    return ExpensesListView()
        .modelContainer(container)
}

#Preview("Empty") {
    ExpensesListView()
        .modelContainer(for: [Category.self, Expense.self], inMemory: true)
}
