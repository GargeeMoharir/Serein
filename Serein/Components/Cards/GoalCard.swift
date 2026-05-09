//
//  GoalCard.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct GoalCard: View {
    
    let title: String
    let deadline: String
    let energyImpact: String
    let progress: Double
    let icon: String
    
    var body: some View {
        DashboardCard {
            VStack(alignment: .leading, spacing: AppSpacing.medium) {
                
                HStack(alignment: .top) {
                    
                    ZStack {
                        Circle()
                            .fill(Color.primaryPeach.opacity(0.2))
                            .frame(width: 40, height: 40)
                        
                        Image(systemName: icon)
                            .font(.system(size: 18, weight: .medium))
                            .foregroundStyle(Color.softRose)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(title)
                            .font(AppTypography.subheadline)
                            .foregroundStyle(Color.textPrimary)
                            .lineLimit(1)
                        
                        Text(deadline)
                            .font(AppTypography.caption)
                            .foregroundStyle(Color.textSecondary)
                    }
                    
                    Spacer()
                    
                    Text(energyImpact)
                        .font(AppTypography.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.border.opacity(0.5))
                        .clipShape(Capsule())
                        .foregroundStyle(Color.textSecondary)
                }
                
                // Progress
                HStack(spacing: AppSpacing.medium) {
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(Color.border)
                                .frame(height: 6)
                            
                            Capsule()
                                .fill(Color.softRose)
                                .frame(width: max(0, geometry.size.width * CGFloat(progress)), height: 6)
                        }
                    }
                    .frame(height: 6)
                    
                    Text("\(Int(progress * 100))%")
                        .font(AppTypography.caption)
                        .foregroundStyle(Color.textSecondary)
                        .frame(width: 36, alignment: .trailing)
                }
            }
        }
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        GoalCard(
            title: "Launch Serein App",
            deadline: "in 2 weeks",
            energyImpact: "High Energy",
            progress: 0.65,
            icon: "sparkles"
        )
        .padding()
    }
}
