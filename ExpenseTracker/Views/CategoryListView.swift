//
//  CategoryListView.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 31/12/2026.
//

import SwiftUI
import SwiftData

struct CategoryRowView: View {
    var category: Category
    @ScaledMetric var symbolSize = 25
    
    var body: some View {
        HStack {
            Image(systemName: category.symbol)
                .frame(width: symbolSize)
                .foregroundStyle(category.displayColour)
            Text(category.name)
        }
    }
}

struct CategoryListView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    @Query(sort: \Category.name, order: .forward) private var categories: [Category]
    
    @State private var isShowingAddEditCategoryView: Bool = false
    @State private var isDeleteCategoryWarningShowing: Bool = false
    
    @State private var categoryToBeDeleted: Category?
    @State private var effectedExpenses = 0
    
    var body: some View {
        List {
            ForEach(categories) { category in
                CategoryRowView(category: category)
            }
            .onDelete { indexSets in
                for indexSet in indexSets {
                    categoryToBeDeleted = categories[indexSet]
                    effectedExpenses = categoryToBeDeleted?.expenses.count ?? 0
                }
                
                isDeleteCategoryWarningShowing.toggle()
            }
            
        }
        .overlay {
            if categories.isEmpty {
                ContentUnavailableView {
                    Label("No Categories", systemImage: "receipts")
                } description: {
                    Text("Tap + to add your first category.")
                }
                
            }
        }
        .navigationDestination(isPresented: $isShowingAddEditCategoryView) {
            AddEditCategoryView()
        }
        
        .confirmationDialog(
            "Are you sure?",
            isPresented: $isDeleteCategoryWarningShowing,
            titleVisibility: .visible) {
                Button("Delete", role: .destructive) {
                    if let category = categoryToBeDeleted {
                        modelContext.delete(category)
                    }
                }
            } message: {
                Text("\(effectedExpenses) to be unassigned from this Category")
            }
        
            .toolbar {
                ToolbarItem {
                    Button {
                        isShowingAddEditCategoryView.toggle()
                    } label: {
                        Label("New Category", systemImage: "plus")
                    }
                }
                
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
    }
}

#Preview {
    CategoryListView()
}

#Preview("With Categories") {
    let container: ModelContainer
    do {
        container = try ModelContainer(
            for: Category.self, Expense.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
    } catch {
        fatalError("Failed to get Categories: \(error)")
    }
    
    let categories = Category.defaults()
    categories.forEach { container.mainContext.insert($0) }
    
    return CategoryListView()
        .modelContainer(container)
}
