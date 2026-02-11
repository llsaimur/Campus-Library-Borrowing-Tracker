//
//  MemberDetailView.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI

struct MemberDetailView: View {
    @Environment(\.managedObjectContext) private var context
    @EnvironmentObject private var holder: LibraryHolder
    @ObservedObject var member: Member
    
    @State private var showingBorrowSheet = false
    
    private var activeLoans: [Loan] {
        holder.loans.filter { $0.member == member && $0.returnedAt == nil }
    }
    
    var body: some View {
        List {
            Section("Profile") {
                LabeledContent("Email", value: member.email ?? "N/A")
                
                HStack {
                    Text("Member Since")
                    Spacer()
                    Text(member.joinedAt ?? Date(), style: .date)
                        .foregroundColor(.secondary)
                }
            }
            
            Section("Active Loans") {
                if activeLoans.isEmpty {
                    Text("No books currently borrowed")
                        .italic()
                        .foregroundColor(.secondary)
                } else {
                    ForEach(activeLoans) { loan in
                        loanRow(loan: loan)
                    }
                }
            }
            
            Section {
                Button("Borrow New Book") {
                    showingBorrowSheet = true
                }
                .frame(maxWidth: .infinity)
                .buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle(member.name ?? "Member Detail")
        .sheet(isPresented: $showingBorrowSheet) {
            BorrowBookSheet(member: member)
        }
    }
    
    private func loanRow(loan: Loan) -> some View {
        HStack {
            VStack(alignment: .leading) {
                Text(loan.book?.title ?? "Unknown Book")
                    .font(.body)
                
                Text("Due: \(loan.dueAt ?? Date(), style: .date)")
                    .font(.caption)
                    .foregroundColor(.red)
            }
            Spacer()
            Button("Return") {
                holder.returnLoan(loan, context)
            }
            .buttonStyle(.bordered)
            .tint(.green)
        }
    }
}
