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
    
    var body: some View {
        HStack {
            Label("Category Symbol", systemImage: "sterlingsign")
            Spacer()
            Text(String(expense.amount))
            Text(String(expense.note))
        }
    }
}

struct ExpensesListView: View {
    @Environment(\.modelContext) var modelContext
    
    @State private var isShowingAddEditExpenseView: Bool = false
    
    /// Loads Expenses and sorts them by date.
    @Query(sort: \Expense.date, order: .forward) private var expenses: [Expense]
    
    /// Groups expenses by calendar day and returns the groups in date order.
    var expensesByDateSorted: [(date: Date, items: [Expense])] {
        Dictionary(grouping: expenses) {
            Calendar.current.startOfDay(for: $0.date)
        }
                .sorted { $0.key < $1.key }
                .map { (date: $0.key, items: $0.value)}
    }
    
    var isExpensesEmpty: Bool {
        if expensesByDateSorted.isEmpty {
            return true
        }
        return false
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
            .navigationTitle("Expense Tracker")
            .sheet(isPresented: $isShowingAddEditExpenseView) { AddEditExpenseView() }
            .navigationDestination(for: Expense.self, destination: { expense in
                AddEditExpenseView(expense: expense)
            })
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button {
                        isShowingAddEditExpenseView.toggle()
                    } label: {
                        Label("New Expense", systemImage: "plus")
                    }
                }
            }
        }
    }
}

#Preview {
    ExpensesListView()
}
