//
//  AddBookView.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//


import SwiftUI

struct AddBookView: View {
    @Environment(\.managedObjectContext) private var context
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var holder: LibraryHolder
    
    @State private var title = ""
    @State private var author = ""
    @State private var isbn = ""
    @State private var selectedCategory: Category?
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Book Details") {
                    TextField("Title", text: $title)
                    TextField("Author", text: $author)
                    TextField("ISBN (Optional)", text: $isbn)
                        .keyboardType(.numbersAndPunctuation)
                }
                
                Section("Classification") {
                    Picker("Category", selection: $selectedCategory) {
                        Text("Uncategorized").tag(Category?.none)
                        ForEach(holder.categories) { cat in
                            Text(cat.name ?? "Unknown").tag(Category?.some(cat))
                        }
                    }
                }
            }
            .navigationTitle("New Book")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        holder.createBook(
                            title: title,
                            author: author,
                            isbn: isbn,
                            category: selectedCategory,
                            context
                        )
                        dismiss()
                    }
                    .disabled(title.isEmpty || author.isEmpty)
                }
            }
        }
    }
}
