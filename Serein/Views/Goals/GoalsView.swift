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
    
    @EnvironmentObject var authManager: AuthManeger
    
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
                            
                            ForEach(authManager.goals) { goal in

                                NavigationLink(destination: GoalDetailView()) {

                                    GoalCard(

                                        title: goal.title,

                                        deadline: goal.deadline.formatted(
                                            date: .abbreviated,
                                            time: .omitted
                                        ),

                                        energyImpact: goal.eneryBalance,

                                        progress: Double(goal.progress) / 100,

                                        icon: "target"

                                    )

                                }
                                .buttonStyle(PlainButtonStyle())

                            }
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
        .task {

            do {

                try await authManager.fetchGoals()

            } catch {

                print(error)

            }

        }
    }
}

#Preview {
    GoalsView()
}
