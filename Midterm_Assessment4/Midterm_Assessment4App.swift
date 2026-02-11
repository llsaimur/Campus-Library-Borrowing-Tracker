//
//  Midterm_Assessment4App.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI

@main
struct Midterm_Assessment4App: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            let context = persistenceController.container.viewContext
            let libraryHolder = LibraryHolder(context)
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(libraryHolder)
        }
    }
}
