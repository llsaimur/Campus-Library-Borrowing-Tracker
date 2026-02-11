//
//  LoanHistoryView.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI

struct LoanHistoryView: View {
    @EnvironmentObject private var holder: LibraryHolder
    
    var body: some View {
        List {
            ForEach(holder.loans) { loan in
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(loan.book?.title ?? "Unknown Book")
                            .font(.headline)
                        Text("Member: \(loan.member?.name ?? "Unknown")")
                            .font(.subheadline)
                    }
                    Spacer()
                    VStack(alignment: .trailing) {
                        Text(loan.borrowedAt ?? Date(), style: .date)
                            .font(.caption)
                        StatusBadge(isReturned: loan.returnedAt != nil)
                    }
                }
            }
        }
        .navigationTitle("Loan History")
    }
}


