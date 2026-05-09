//
//  QuickActionButton.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct QuickActionButton: View {
    
    let title: String
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: AppSpacing.small) {
                ZStack {
                    Circle()
                        .fill(Color.cardBackground)
                        .frame(width: 56, height: 56)
                        .shadow(color: Color.shadow, radius: 8, x: 0, y: 4)
                    
                    Image(systemName: icon)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(Color.primaryPeach)
                }
                
                Text(title)
                    .font(AppTypography.caption)
                    .foregroundStyle(Color.textPrimary)
            }
        }
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        HStack(spacing: AppSpacing.large) {
            QuickActionButton(title: "Journal", icon: "book.pages", action: {})
            QuickActionButton(title: "Focus", icon: "timer", action: {})
            QuickActionButton(title: "Breathe", icon: "wind", action: {})
        }
    }
}
