//
//  LifeAreaDetailView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct LifeAreaDetailView: View {
    let title: String
    let icon: String
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: AppSpacing.sectionSpacing) {
                
                // Header
                HStack(spacing: AppSpacing.medium) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.primaryPeach.opacity(0.3), Color.softRose.opacity(0.1)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 60, height: 60)
                        
                        Image(systemName: icon)
                            .font(.system(size: 24, weight: .medium))
                            .foregroundStyle(Color.softRose)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(title)
                            .font(AppTypography.largeTitle)
                            .foregroundStyle(Color.textPrimary)
                        Text("Balanced & Stable")
                            .font(AppTypography.subheadline)
                            .foregroundStyle(Color.success)
                    }
                }
                
                // Content Placeholder
                DashboardCard {
                    VStack(alignment: .leading, spacing: AppSpacing.medium) {
                        Text("Recent Activity")
                            .font(AppTypography.heading)
                            .foregroundStyle(Color.textPrimary)
                        
                        Text("You've been consistent in this area over the past 2 weeks.")
                            .font(AppTypography.body)
                            .foregroundStyle(Color.textSecondary)
                    }
                }
                
                // Goals for this area
                VStack(spacing: AppSpacing.medium) {
                    SectionHeader(title: "Active Goals")
                    
                    GoalCard(
                        title: "Improve \(title)",
                        deadline: "Ongoing",
                        energyImpact: "Balanced",
                        progress: 0.5,
                        icon: icon
                    )
                }
            }
            .padding(AppSpacing.screenPadding)
        }
        .background(Color.appBackground)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        LifeAreaDetailView(title: "Academics", icon: "book.closed")
    }
}
