//
//  AddMemberView.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//


import SwiftUI

struct AddMemberView: View {
    @Environment(\.managedObjectContext) private var context
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var holder: LibraryHolder
    
    @State private var name = ""
    @State private var email = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Member Information")) {
                    TextField("Full Name", text: $name)
                        .textInputAutocapitalization(.words)
                    
                    TextField("Email Address", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }
                
                Section {
                    Button("Register Member") {
                        holder.createMember(name: name, email: email, context)
                        dismiss()
                    }
                    .frame(maxWidth: .infinity)
                    .disabled(name.trim() == "" || !email.contains("@"))
                }
            }
            .navigationTitle("New Member")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}


