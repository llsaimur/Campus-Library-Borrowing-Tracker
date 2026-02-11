//
//  BorrowBookSheet.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI

struct BorrowBookSheet: View {
    @Environment(\.managedObjectContext) private var context
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var holder: LibraryHolder
    let member: Member
    
    var body: some View {
        NavigationStack {
            List {
                let availableBooks = holder.books.filter { $0.isAvailable }
                
                if availableBooks.isEmpty {
                    ContentUnavailableView("No Books Available", systemImage: "tray.full")
                } else {
                    ForEach(availableBooks) { book in
                        Button {
                            holder.borrowBook(member: member, book: book, context)
                            dismiss()
                        } label: {
                            VStack(alignment: .leading) {
                                Text(book.title ?? "Untitled").font(.headline)
                                Text(book.author ?? "Unknown").font(.subheadline).foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Borrow a Book")
            .toolbar {
                Button("Cancel") { dismiss() }
            }
        }
    }
}
