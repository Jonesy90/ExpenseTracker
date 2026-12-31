//
//  AddEditCategoryView.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 31/12/2026.
//

import SwiftUI
import SwiftData

struct AddEditCategoryView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State private var name: String = String()
    @State private var symbol: String = String()
    @State private var colour: CategoryColour = CategoryColour.blue
    
    var body: some View {
        Form {
            Section("Preview") {
                Label {
                    Text(name.isEmpty ? "Category Name" : name)
                } icon: {
                    Image(systemName: symbol)
                        .foregroundStyle(colour.colour)
                }
                
            }
            
            Section("Name") {
                TextField("Category Name", text: $name)
            }
            
            Section("Symbol") {
                Picker("Category Symbol", selection: $symbol) {
                    ForEach(Category.symbols(), id: \.self) { symbol in
                        Image(systemName: symbol)
                    }
                }
            }
            
            Section("Colour") {
                Picker("Category Colour", selection: $colour) {
                    ForEach(CategoryColour.allCases, id: \.self) { option in
                        Label {
                            Text(option.rawValue.capitalized)
                        } icon: {
                            Image(systemName: "circle.fill")
                                .foregroundStyle(option.colour)
                        }
                    }
                }
                .pickerStyle(.inline)
            }
            
            Button("Save") {
                let newCategory = Category(name: name, symbol: symbol, colour: colour.rawValue)
                modelContext.insert(newCategory)
                dismiss()
            }
            .disabled(name.isEmpty)
        }
        
    }
}

#Preview {
    AddEditCategoryView()
}
