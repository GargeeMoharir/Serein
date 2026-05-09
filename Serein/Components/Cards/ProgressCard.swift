//
//  ProgressCard.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct ProgressCard: View {
    
    let title: String
    let subtitle: String
    let progress: Double // 0.0 to 1.0
    
    var body: some View {
        DashboardCard {
            VStack(alignment: .leading, spacing: AppSpacing.medium) {
                
                Text(title)
                    .font(AppTypography.heading)
                    .foregroundStyle(Color.textPrimary)
                
                Text(subtitle)
                    .font(AppTypography.body)
                    .foregroundStyle(Color.textSecondary)
                
                // Custom Progress Bar
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.border)
                            .frame(height: 8)
                        
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [Color.primaryPeach, Color.softRose],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: max(0, geometry.size.width * CGFloat(progress)), height: 8)
                            .animation(.spring(response: 0.6, dampingFraction: 0.8), value: progress)
                    }
                }
                .frame(height: 8)
                .padding(.top, AppSpacing.small)
            }
        }
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        ProgressCard(title: "Energy Overview", subtitle: "You’ve maintained a healthy balance this week.", progress: 0.72)
            .padding()
    }
}
