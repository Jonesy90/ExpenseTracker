//
//  ExpensesList.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 30/12/2026.
//

// TODO: Load expenses sorted by date

import SwiftUI
import SwiftData

struct ExpensesList: View {
    /// Loads Expenses and sorts them by date.
    @Query(sort: \Expense.date, order: .forward) private var expenses: [Expense]
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    ExpensesList()
}
