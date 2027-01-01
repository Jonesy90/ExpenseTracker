//
//  AddEditExpenseView.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 30/12/2026.
//

import SwiftUI
import SwiftData

struct AddEditExpenseView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    
    @Query(sort: \Category.name, order: .forward) private var categories: [Category]
    
    @State private var amount: Decimal? = nil
    @State private var date: Date = Date()
    @State private var note: String = String()
    @State private var category: Category?  = nil
    
    var expense: Expense?
    
    var isEditing: Bool {
        expense != nil
    }
    
    var body: some View {
        Form {
            Section("Amount") {
                TextField("Amount", value: $amount, format: .currency(code: "GBP"))
                    .keyboardType(.decimalPad)
            }
            
            Section("Date") {
                DatePicker("Expense Date", selection: $date ,displayedComponents: .date)
            }
            
            Section("Note") {
                TextEditor(text: $note)
                    .frame(height: 200)
                    .frame(maxWidth: .infinity)
            }
            
            Section("Expense Category") {
                Picker("Category", selection: $category) {
                    Label(Category.uncategorisedCategory.name.capitalized, systemImage: Category.uncategorisedCategory.symbol)
                        .tag(nil as Category?)
                    ForEach(categories) { item in
                        Label(item.name, systemImage: item.symbol)
                            .tag(item as Category?)
                    }
                }
            }
        }
        .onAppear {
            if let expense = expense {
                amount = expense.amount
                date = expense.date
                note = expense.note
                category = expense.category
            }
        }
        .navigationTitle(isEditing ? "Edit Expense" : "New Expense")
        .navigationBarBackButtonHidden(isEditing)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                Button {
                    /// Safely unwraps the 'amount' because it is optional.
                    guard let amount else { return }
                    
                    if let expense {
                        expense.amount = amount
                        expense.date = date
                        expense.note = note
                        expense.category = category
                    } else {
                        let newExpense = Expense(amount: amount, date: date, note: note, category: category)
                        modelContext.insert(newExpense)
                    }
                    
                    dismiss()
                } label: {
                    Label(isEditing ? "Save Changes" : "Add Expense", systemImage: isEditing ? "checkmark" : "plus")
                }
                /// Disables the 'Add Expense Button' if the amount is empty or is less than or equal to zero.
                .disabled((amount ?? 0) <= 0)
            }
            
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
    }
}

#Preview("Without Defaults") {
    NavigationStack {
        AddEditExpenseView()
    }
}

#Preview("With Defaults") {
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
    
    return AddEditExpenseView()
        .modelContainer(container)
}
