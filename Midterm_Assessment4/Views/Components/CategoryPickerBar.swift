//
//  CategoryPickerBar.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI

struct CategoryPickerBar: View {
    @Environment(\.managedObjectContext) private var context
    @EnvironmentObject var holder: LibraryHolder
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                categoryButton(title: "All", category: nil)
                
                ForEach(holder.categories) { cat in
                    categoryButton(title: cat.name ?? "Unknown", category: cat)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
    }
    
    private func categoryButton(title: String, category: Category?) -> some View {
        Button {
            holder.setCategory(category, context)
        } label: {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(holder.selectedCategory == category ? Color.accentColor : Color.secondary.opacity(0.1))
                .foregroundColor(holder.selectedCategory == category ? .white : .primary)
                .clipShape(Capsule())
        }
    }
}
