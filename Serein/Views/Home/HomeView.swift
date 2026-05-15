//
//  HomeView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct HomeView: View {
    @State private var showingJournal = false
    @State private var showingFocus = false
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: AppSpacing.sectionSpacing) {
                    
                    // MARK: - Greeting
                    VStack(alignment: .leading, spacing: AppSpacing.small) {
                        Text("Good Morning")
                            .font(AppTypography.largeTitle)
                            .foregroundStyle(Color.textPrimary)
                        
                        Text("Your life feels balanced today.")
                            .font(AppTypography.body)
                            .foregroundStyle(Color.textSecondary)
                    }
                    
                    // MARK: - Energy Overview
                    EnergyWidget(energyLevel: 0.72)
                    
                    // MARK: - Quick Actions
                    HStack(spacing: AppSpacing.large) {
                        QuickActionButton(title: "Journal", icon: "book.pages") {
                            showingJournal = true
                        }
                        
                        QuickActionButton(title: "Focus", icon: "timer") {
                            showingFocus = true
                        }
                        
                        QuickActionButton(title: "Breathe", icon: "wind") {
                            // Lightweight alert or animation placeholder
                        }
                        
                        QuickActionButton(title: "Reflect", icon: "sparkles") {
                            showingJournal = true
                        }
                    }
                    .frame(maxWidth: .infinity)
                    
                    // MARK: - Today's Priorities
                    VStack(spacing: AppSpacing.medium) {
                        SectionHeader(title: "Today's Priorities")
                        
//                        DashboardCard {
//                            VStack(spacing: AppSpacing.medium) {
//                                NavigationLink(destination: GoalDetailView(goal: )) {
//                                    priorityRow(title: "Internship Preparation", subtitle: "Complete DSA revision")
//                                }
//                                
//                                NavigationLink(destination: GoalDetailView()) {
//                                    priorityRow(title: "Health", subtitle: "Evening walk & hydration")
//                                }
//                            }
//                        }
                    }
                    
                    // MARK: - Routine Consistency
                    VStack(spacing: AppSpacing.medium) {
                        SectionHeader(title: "Routines")
                        
                        NavigationLink(destination: RoutineView()) {
                            ProgressCard(
                                title: "Daily Consistency",
                                subtitle: "4 of 5 routines completed today.",
                                progress: 0.8
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(AppSpacing.screenPadding)
            }
            .background(Color.appBackground)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "bell.badge")
                            .foregroundStyle(Color.textPrimary)
                    }
                }
            }
            .sheet(isPresented: $showingJournal) {
                JournalView()
            }
            .alert("Focus Session", isPresented: $showingFocus) {
                Button("Start 25m Focus", action: {})
                Button("Cancel", role: .cancel, action: {})
            } message: {
                Text("Start a deep work session to maximize your energy.")
            }
        }
    }
    
    // MARK: - Priority Row
    func priorityRow(title: String, subtitle: String) -> some View {
        HStack(alignment: .top, spacing: AppSpacing.medium) {
            Circle()
                .fill(Color.primaryPeach)
                .frame(width: 10, height: 10)
                .padding(.top, 6)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(AppTypography.subheadline)
                    .foregroundStyle(Color.textPrimary)
                
                Text(subtitle)
                    .font(AppTypography.caption)
                    .foregroundStyle(Color.textSecondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(Color.textSecondary)
                .font(.system(size: 12))
        }
    }
}

#Preview {
    HomeView()
}
