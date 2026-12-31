//
//  CategoryListView.swift
//  ExpenseTracker
//
//  Created by Michael Jones on 31/12/2026.
//

import SwiftUI
import SwiftData

struct CategoryListView: View {
    @Environment(\.modelContext) var modelContext
    @Query(sort: \Category.name, order: .forward) private var categories: [Category]
    
    @State private var isShowingAddEditCategoryView: Bool = false
    
    var body: some View {
        List {
            ForEach(categories) { category in
                HStack {
                    Image(systemName: category.symbol)
                        .foregroundStyle(category.displayColour)
                    Text(category.name)
                }
            }
            .onDelete { indexSet in
                for index in indexSet {
                    let category = categories[index]
                    modelContext.delete(category)
                }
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
        .toolbar {
            ToolbarItem {
                Button {
                    isShowingAddEditCategoryView.toggle()
                } label: {
                    Label("New Category", systemImage: "plus")
                }
            }
        }
    }
}

#Preview {
    CategoryListView()
}
