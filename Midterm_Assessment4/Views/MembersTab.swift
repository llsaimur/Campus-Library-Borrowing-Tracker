//
//  MembersTab.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI

struct MembersTab: View {
    @Environment(\.managedObjectContext) private var context
    @EnvironmentObject private var holder: LibraryHolder
    @State private var showingAddMember = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(holder.members) { member in
                    NavigationLink(destination: MemberDetailView(member: member)) {
                        VStack(alignment: .leading) {
                            Text(member.name ?? "Unknown Member")
                                .font(.headline)
                            Text(member.email ?? "No Email")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .onDelete { offsets in
                    offsets.map { holder.members[$0] }.forEach { holder.deleteMember($0, context) }
                }
            }
            .navigationTitle("Members")
            .toolbar {
                Button { showingAddMember = true } label: {
                    Image(systemName: "person.badge.plus")
                }
            }
            .sheet(isPresented: $showingAddMember) {
                AddMemberView()
            }
        }
    }
}
