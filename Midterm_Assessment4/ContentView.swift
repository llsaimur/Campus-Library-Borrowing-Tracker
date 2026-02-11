//
//  ContentView.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            BooksTab()
                .tabItem {
                    Label("Books", systemImage: "books.vertical.fill")
                }
                .tag(0)

            MembersTab()
                .tabItem {
                    Label("Members", systemImage: "person.2.fill")
                }
                .tag(1)

            NavigationStack {
                List {
                    NavigationLink("Manage Categories", destination: CategoriesView())
                    NavigationLink("Loan History", destination: LoanHistoryView())
                }
                .navigationTitle("Admin")
            }
            .tabItem {
                Label("Admin", systemImage: "gearshape.fill")
            }
            .tag(2)
        }
    }
}


#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
