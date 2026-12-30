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
    
    @State private var amount: Double = Double()
    @State private var date: Date = Date()
    @State private var note: String = String()
    @State private var category: Category?  = nil 
    
    var body: some View {
        // TODO: Fields for amount, date, category and note
        NavigationStack {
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
                    // TODO: User can select some Categories.
                }
            }
            .navigationTitle("Add Expense")
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button {
                        print("New Expense Added.")
                        
                        let newExpense = Expense(amount: amount, date: date, note: note)
                        modelContext.insert(newExpense)
                        
                        dismiss()
                    } label: {
                        Label("Add Expense", systemImage: "plus")
                    }
                    // TODO: Disable Save for an empty or zero amount
                    .disabled(amount <= 0)
                }
                
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    AddEditExpenseView()
}
