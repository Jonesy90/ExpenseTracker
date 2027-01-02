//
//  ExpenseTotals.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 01/01/2027.
//

import Foundation
import SwiftData

enum ExpenseTotals {
    /// Returns the expenses whose dates fall within the same calendar month as 'month'.
    static func expensesInMonth(_ expenses: [Expense], month: Date, calendar: Calendar = Calendar.current) -> [Expense] {
        // The month's interval runs from its first instant to the first of the next month.
        guard let interval = calendar.dateInterval(of: .month, for: month) else { return [] }
        
        return expenses.filter { expense in
            expense.date >= interval.start && expense.date < interval.end
        }
    }
    
    /// Calculates the total amount for an array of Expense.
    /// - Parameter expenses: An array of Expense.
    /// - Returns: A decimal total amount from the [Expense].
    static func total(of expenses: [Expense]) -> Decimal {
        expenses.reduce(0) { $0 + $1.amount }
    }
    
    
    /// Generates a [CategorySummary] with the total amount for each category.
    /// - Parameter expenses: An array of Expense
    /// - Returns: Returns an array of CategorySummary.
    static func categoryTotals(of expenses: [Expense]) -> [CategorySummary] {
        var summaryItems: [CategorySummary] = []
        
        let categoryGroups = Dictionary(grouping: expenses) { $0.category }
        for group in categoryGroups {
            let item = CategorySummary(
                category: group.key,
                total: total(of: group.value)
            )
            
            summaryItems.append(item)
        }
        
        return summaryItems.sorted { $0.total > $1.total }
    }
    
    struct CategorySummary: Identifiable {
        let category: Category?
        let total: Decimal
        
        var id: PersistentIdentifier? {
            category?.persistentModelID
        }
    }
}
