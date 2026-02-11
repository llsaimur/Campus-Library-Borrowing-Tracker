//
//  EditBookView.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI

struct EditBookView: View {
    @Environment(\.managedObjectContext) private var context
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var holder: LibraryHolder
    
    @ObservedObject var book: Book
    
    @State private var title = ""
    @State private var author = ""
    @State private var isbn = ""
    @State private var selectedCategory: Category?
    
    var body: some View {
        Form {
            Section("Update Information") {
                TextField("Title", text: $title)
                TextField("Author", text: $author)
                TextField("ISBN", text: $isbn)
            }
            
            Section("Category") {
                Picker("Category", selection: $selectedCategory) {
                    Text("None").tag(Category?.none)
                    ForEach(holder.categories) { cat in
                        Text(cat.name ?? "").tag(Category?.some(cat))
                    }
                }
            }
            
            Section {
                Button("Delete Book", role: .destructive) {
                    holder.deleteBook(book, context)
                    dismiss()
                }
            }
        }
        .navigationTitle("Edit Book")
        .onAppear {
            title = book.title ?? ""
            author = book.author ?? ""
            isbn = book.isbn ?? ""
            selectedCategory = book.category
        }
        .toolbar {
            Button("Save") {
                book.title = title
                book.author = author
                book.isbn = isbn
                book.category = selectedCategory
                holder.saveContext(context)
                dismiss()
            }
        }
    }
}
