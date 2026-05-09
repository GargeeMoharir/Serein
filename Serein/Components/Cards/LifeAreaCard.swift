//
//  LifeAreaCard.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct LifeAreaCard: View {
    
    let title: String
    let icon: String
    let balance: Double // 0.0 to 1.0
    
    var body: some View {
        DashboardCard {
            VStack(alignment: .leading, spacing: AppSpacing.medium) {
                
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.primaryPeach.opacity(0.3), Color.softRose.opacity(0.1)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 48, height: 48)
                    
                    Image(systemName: icon)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(Color.softRose)
                }
                
                Spacer(minLength: AppSpacing.small)
                
                Text(title)
                    .font(AppTypography.subheadline)
                    .foregroundStyle(Color.textPrimary)
                
                // Balance Indicator
                HStack(spacing: AppSpacing.small) {
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(Color.border)
                                .frame(height: 4)
                            
                            Capsule()
                                .fill(
                                    balance > 0.7 ? Color.success.opacity(0.7) :
                                        (balance > 0.4 ? Color.warning.opacity(0.7) : Color.danger.opacity(0.7))
                                )
                                .frame(width: max(0, geometry.size.width * CGFloat(balance)), height: 4)
                        }
                    }
                    .frame(height: 4)
                    
                    Text(balance > 0.7 ? "Balanced" : (balance > 0.4 ? "Okay" : "Needs Focus"))
                        .font(AppTypography.caption)
                        .foregroundStyle(Color.textSecondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
            }
        }
        .frame(height: 140)
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        HStack {
            LifeAreaCard(title: "Academics", icon: "book.closed", balance: 0.8)
            LifeAreaCard(title: "Health", icon: "heart", balance: 0.3)
        }
        .padding()
    }
}
