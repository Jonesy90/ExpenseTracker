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
    var amount: Double
    var date: Date
    var note: String
    var category: Category?
    
    init(amount: Double, date: Date, note: String, category: Category? = nil) {
        self.amount = amount
        self.date = date
        self.note = note
        self.category = category
    }
    
    static let example = Expense(amount: 20.0, date: Date.now, note: "Test")
}
