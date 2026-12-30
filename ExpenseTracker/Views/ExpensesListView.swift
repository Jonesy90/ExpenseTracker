//
//  ExpensesList.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 30/12/2026.
//

// TODO: Load expenses sorted by date

import SwiftUI
import SwiftData

struct ExpenseRow: View {
    var expense: Expense
    
    var body: some View {
        HStack {
            Label("Category Symbol", systemImage: "sterlingsign")
            
            Spacer()
            
            Text(String(expense.amount))
        }
    }
}

struct ExpensesListView: View {
    /// Loads Expenses and sorts them by date.
    @Query(sort: \Expense.date, order: .forward) private var expenses: [Expense]
    
    var body: some View {
        ForEach(expenses, id: \.self) { expense in
            ExpenseRow(expense: expense)
        }
    }
}

#Preview {
    ExpensesListView()
}
