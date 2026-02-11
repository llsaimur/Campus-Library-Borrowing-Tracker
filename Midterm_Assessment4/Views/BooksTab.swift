//
//  BooksTab.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//


import SwiftUI

struct BooksTab: View {
    @Environment(\.managedObjectContext) private var context
    @EnvironmentObject private var holder: LibraryHolder
    
    @State private var showingAddBook = false
    @State private var searchDraft: String = ""
    
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                SearchBar(text: $searchDraft)
                    .onChange(of: searchDraft) { _, newValue in
                        holder.setSearch(newValue, context)
                    }
                
                CategoryPickerBar()
                
                if holder.books.isEmpty {
                    ContentUnavailableView("No Books Found", systemImage: "book.closed", description: Text("Try changing your filters or add a new book."))
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(holder.books) { book in
                                NavigationLink(destination: EditBookView(book: book)) {
                                    BookCard(book: book)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Campus Library")
            .toolbar {
                Button { showingAddBook = true } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title3)
                }
            }
            .sheet(isPresented: $showingAddBook) {
                AddBookView()
            }
            .onAppear { holder.refreshAll(context) }
        }
    }
}
