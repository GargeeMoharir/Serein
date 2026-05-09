//
//  JournalView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct JournalView: View {
    @State private var journalText: String = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                TextEditor(text: $journalText)
                    .font(AppTypography.body)
                    .foregroundStyle(Color.textPrimary)
                    .padding()
                    .background(Color.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
                    .shadow(color: Color.shadow, radius: 5, x: 0, y: 2)
                    .padding(AppSpacing.screenPadding)
            }
            .background(Color.appBackground)
            .navigationTitle("New Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        // Save action
                    }
                    .font(AppTypography.subheadline)
                    .foregroundStyle(Color.primaryPeach)
                }
            }
        }
    }
}

#Preview {
    JournalView()
}
