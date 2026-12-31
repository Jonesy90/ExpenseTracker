//
//  Expense.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 30/12/2026.
//

import Foundation
import SwiftData

// TODO: Design **Expense**: amount, date, note, optional category
@Model
class Expense {
    var amount: Decimal
    var date: Date
    var note: String
    var category: Category?
    
    init(amount: Decimal, date: Date, note: String, category: Category? = nil) {
        self.amount = amount
        self.date = date
        self.note = note
        self.category = category
    }
}
