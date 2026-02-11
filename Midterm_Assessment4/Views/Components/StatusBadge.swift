//
//  StatusBadge.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//

import SwiftUI

struct StatusBadge: View {
    let isReturned: Bool
    var body: some View {
        Text(isReturned ? "Returned" : "On Loan")
            .font(.system(size: 10, weight: .bold))
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(isReturned ? Color.green.opacity(0.2) : Color.orange.opacity(0.2))
            .foregroundColor(isReturned ? .green : .orange)
            .clipShape(Capsule())
    }
}
