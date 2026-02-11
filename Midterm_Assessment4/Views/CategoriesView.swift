//
//  CategoriesView.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI

struct CategoriesView: View {
    @Environment(\.managedObjectContext) private var context
    @EnvironmentObject private var holder: LibraryHolder
    @State private var newCategoryName: String = ""

    var body: some View {
        List {
            Section("Create New Category") {
                HStack {
                    TextField("e.g. Science Fiction", text: $newCategoryName)
                    Button("Add") {
                        holder.createCategory(name: newCategoryName, context)
                        newCategoryName = ""
                    }
                    .disabled(newCategoryName.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }

            Section("Existing Categories") {
                if holder.categories.isEmpty {
                    Text("No categories yet").foregroundColor(.secondary)
                } else {
                    ForEach(holder.categories) { category in
                        Text(category.name ?? "Unknown")
                    }
                    .onDelete { offsets in
                        offsets.map { holder.categories[$0] }.forEach { context.delete($0) }
                        holder.saveContext(context)
                    }
                }
            }
        }
        .navigationTitle("Manage Categories")
    }
}
