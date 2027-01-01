//
//  Category.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 30/12/2026.
//

import Foundation
import SwiftUI
import SwiftData

enum CategoryColour: String, CaseIterable {
    case orange, blue, yellow, pink, purple, red, brown, gray
    
    var colour: Color {
        switch self {
        case .orange: return .orange
        case .blue: return .blue
        case .yellow: return .yellow
        case .pink: return .pink
        case .purple: return .purple
        case .red: return .red
        case .brown: return .brown
        case .gray: return .gray
        }
    }
}

@Model
class Category {
    var name: String
    var symbol: String
    var colour: String
    var monthlyLimit: Decimal?
    @Relationship(deleteRule: .nullify, inverse: \Expense.category) var expenses: [Expense]
    
    static let uncategorisedCategory = Category(name: "uncategorised", symbol: "questionmark.folder", colour: CategoryColour.gray.rawValue)
    
    var displayColour: Color {
        CategoryColour(rawValue: colour)?.colour ?? .gray
    }
    
    init(name: String, symbol: String, colour: String, monthly_limit: Decimal? = nil, expenses: [Expense] = []) {
        self.name = name
        self.symbol = symbol
        self.colour = colour
        self.monthlyLimit = monthly_limit
        self.expenses = expenses
    }
    
    static func symbols() -> [String] {
        return [
            "airplane",
            "bus",
        ]
    }
    
    static func defaults() -> [Category] {
        return [
            Category(name: "Food & Drink", symbol: "fork.knife", colour: CategoryColour.orange.rawValue),
            Category(name: "Transport", symbol: "car.fill", colour: CategoryColour.blue.rawValue),
            Category(name: "Bills", symbol: "bolt.fill", colour: CategoryColour.yellow.rawValue),
            Category(name: "Shopping", symbol: "bag.fill", colour: CategoryColour.pink.rawValue),
            Category(name: "Entertainment", symbol: "film", colour: CategoryColour.purple.rawValue),
            Category(name: "Health", symbol: "cross.case.fill", colour: CategoryColour.red.rawValue),
            Category(name: "Home", symbol: "house.fill", colour: CategoryColour.brown.rawValue),
            Category(name: "Other", symbol: "ellipsis.circle", colour: CategoryColour.gray.rawValue)
        ]
    }
    
    static func insertDefaults(into modelContext: ModelContext) throws {
        // Fetches all Categories
        let descriptor = FetchDescriptor<Category>()
        // Counts how many Categories are currently available.
        let count = try modelContext.fetchCount(descriptor)
        
        // If no Categories are available, it will insert the default Categories to the modelContext.
        if count == 0 {
            for category in Category.defaults() {
                modelContext.insert(category)
            }
        }
    }
}
