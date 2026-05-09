//
//  GoalsView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct GoalsView: View {
    
    @State private var selectedCategory: String = "All"
    @State private var showingAddGoal = false
    let categories = ["All", "High Energy", "Low Energy", "Upcoming"]
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: AppSpacing.sectionSpacing) {
                        
                        // Header
                        VStack(alignment: .leading, spacing: AppSpacing.small) {
                            Text("Your Goals")
                                .font(AppTypography.largeTitle)
                                .foregroundStyle(Color.textPrimary)
                        }
                        
                        // Category Filter
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: AppSpacing.small) {
                                ForEach(categories, id: \.self) { category in
                                    Text(category)
                                        .font(AppTypography.subheadline)
                                        .padding(.horizontal, AppSpacing.medium)
                                        .padding(.vertical, AppSpacing.small)
                                        .background(selectedCategory == category ? Color.primaryPeach : Color.cardBackground)
                                        .foregroundStyle(selectedCategory == category ? .white : Color.textPrimary)
                                        .clipShape(Capsule())
                                        .onTapGesture {
                                            withAnimation {
                                                selectedCategory = category
                                            }
                                        }
                                }
                            }
                        }
                        
                        // Goals List
                        VStack(spacing: AppSpacing.medium) {
                            NavigationLink(destination: GoalDetailView()) {
                                GoalCard(
                                    title: "Launch Serein App",
                                    deadline: "in 2 weeks",
                                    energyImpact: "High Energy",
                                    progress: 0.65,
                                    icon: "rocket"
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            NavigationLink(destination: GoalDetailView()) {
                                GoalCard(
                                    title: "Read 10 Books",
                                    deadline: "in 2 months",
                                    energyImpact: "Low Energy",
                                    progress: 0.30,
                                    icon: "book.fill"
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            NavigationLink(destination: GoalDetailView()) {
                                GoalCard(
                                    title: "Run 5k Marathon",
                                    deadline: "in 1 week",
                                    energyImpact: "High Energy",
                                    progress: 0.90,
                                    icon: "figure.run"
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                        .padding(.bottom, 80) // Padding for FAB
                    }
                    .padding(AppSpacing.screenPadding)
                }
                
                FloatingActionButton(icon: "plus") {
                    showingAddGoal = true
                }
                .padding(AppSpacing.screenPadding)
                .padding(.bottom, AppSpacing.medium)
                
            }
            .background(Color.appBackground)
            .navigationBarTitleDisplayMode(.inline)
            .navigationTitle("Goals")
            .sheet(isPresented: $showingAddGoal) {
                AddGoalView()
            }
        }
    }
}

#Preview {
    GoalsView()
}
