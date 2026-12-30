//
//  Category.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 30/12/2026.
//

import Foundation

// TODO: Design **Category**: name, symbol, colour, optional monthly limit, list of expenses
struct Category {
    var name: String
    var symbol: String
    var colour: String
    var monthly_limit: Double?
    var expenses: [Expense]
}
