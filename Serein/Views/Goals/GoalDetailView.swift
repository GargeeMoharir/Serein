//
//  GoalDetailView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct GoalDetailView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: AppSpacing.sectionSpacing) {
                
                // Header
                VStack(alignment: .leading, spacing: AppSpacing.medium) {
                    Text("Launch Serein App")
                        .font(AppTypography.largeTitle)
                        .foregroundStyle(Color.textPrimary)
                    
                    HStack(spacing: AppSpacing.small) {
                        Image(systemName: "calendar")
                            .foregroundStyle(Color.textSecondary)
                        Text("Due in 2 weeks")
                            .font(AppTypography.subheadline)
                            .foregroundStyle(Color.textSecondary)
                    }
                }
                
                // Progress
                DashboardCard {
                    VStack(alignment: .leading, spacing: AppSpacing.medium) {
                        Text("Progress")
                            .font(AppTypography.heading)
                            .foregroundStyle(Color.textPrimary)
                        
                        ProgressView(value: 0.65)
                            .tint(Color.primaryPeach)
                        
                        Text("65% Complete")
                            .font(AppTypography.caption)
                            .foregroundStyle(Color.textSecondary)
                    }
                }
                
                // Linked Routines
                VStack(spacing: AppSpacing.medium) {
                    SectionHeader(title: "Linked Routines")
                    
                    DashboardCard {
                        VStack(spacing: AppSpacing.medium) {
                            HStack {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(Color.success)
                                Text("Code for 2 hours")
                                    .font(AppTypography.body)
                                    .foregroundStyle(Color.textPrimary)
                                Spacer()
                            }
                            
                            HStack {
                                Image(systemName: "circle")
                                    .foregroundStyle(Color.textSecondary)
                                Text("Review PRs")
                                    .font(AppTypography.body)
                                    .foregroundStyle(Color.textPrimary)
                                Spacer()
                            }
                        }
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
        GoalDetailView()
    }
}
