//
//  Category.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 30/12/2026.
//

import Foundation
import SwiftData

// TODO: Design **Category**: name, symbol, colour, optional monthly limit, list of expenses
@Model
class Category {
    var name: String
    var symbol: String
    var colour: String
    var monthly_limit: Double?
    @Relationship(deleteRule: .nullify, inverse: \Expense.category) var expenses: [Expense]
    
    init(name: String, symbol: String, colour: String, monthly_limit: Double? = nil, expenses: [Expense]) {
        self.name = name
        self.symbol = symbol
        self.colour = colour
        self.monthly_limit = monthly_limit
        self.expenses = expenses
    }
}
