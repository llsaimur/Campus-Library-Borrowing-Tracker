//
//  BookCard.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI

struct BookCard: View {
    @ObservedObject var book: Book
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.accentColor.opacity(0.1))
                    .frame(height: 120)
                
                Image(systemName: "book.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.accentColor.opacity(0.5))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                Circle()
                    .fill(book.isAvailable ? Color.green : Color.red)
                    .frame(width: 12, height: 12)
                    .padding(8)
            }
            
            Text(book.title ?? "Untitled")
                .font(.headline)
                .lineLimit(1)
            
            Text(book.author ?? "Unknown Author")
                .font(.caption)
                .foregroundColor(.secondary)
                .lineLimit(1)
            
            Text(book.isAvailable ? "Available" : "Borrowed")
                .font(.caption2)
                .fontWeight(.bold)
                .foregroundColor(book.isAvailable ? .green : .red)
        }
        .padding(10)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}
