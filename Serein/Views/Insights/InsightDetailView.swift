//
//  InsightDetailView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI
import Charts

struct InsightDetailView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: AppSpacing.sectionSpacing) {
                
                // Header
                VStack(alignment: .leading, spacing: AppSpacing.small) {
                    Text("Deep Dive")
                        .font(AppTypography.largeTitle)
                        .foregroundStyle(Color.textPrimary)
                    Text("Your energy trends over time.")
                        .font(AppTypography.body)
                        .foregroundStyle(Color.textSecondary)
                }
                
                // Expanded Chart Placeholder
                DashboardCard {
                    VStack(alignment: .leading, spacing: AppSpacing.medium) {
                        Text("Historical Analysis")
                            .font(AppTypography.heading)
                            .foregroundStyle(Color.textPrimary)
                        
                        // Fake chart
                        HStack(alignment: .bottom, spacing: 8) {
                            ForEach(0..<14) { i in
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color.primaryPeach.opacity(Double.random(in: 0.3...1.0)))
                                    .frame(height: CGFloat.random(in: 40...150))
                            }
                        }
                        .frame(height: 150)
                        .frame(maxWidth: .infinity)
                    }
                }
                
                DashboardCard {
                    VStack(alignment: .leading, spacing: AppSpacing.small) {
                        Text("Key Takeaway")
                            .font(AppTypography.heading)
                            .foregroundStyle(Color.textPrimary)
                        Text("You tend to have higher energy early in the week. Try scheduling demanding tasks on Mondays and Tuesdays.")
                            .font(AppTypography.body)
                            .foregroundStyle(Color.textSecondary)
                    }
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
        InsightDetailView()
    }
}
