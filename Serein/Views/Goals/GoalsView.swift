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
    @State private var showDeleteConfirmation = false
    @State private var goalToEdit: Goal?
    @State private var goalToDelete: Goal?
    
    let categories = ["All", "High Energy", "Balanced", "Low Energy"]
    
    @EnvironmentObject var authManager: AuthManeger
    @Environment(\.dismiss) private var dismiss
    
    var filteredGoals: [Goal] {
        if selectedCategory == "All" {
            return authManager.goals
        } else {
            let filterValue = selectedCategory.replacingOccurrences(of: " Energy", with: "")
            return authManager.goals.filter { $0.eneryBalance == filterValue }
        }
    }
    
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
                            
                            ForEach(filteredGoals) { goal in

                                NavigationLink(destination: GoalDetailView(goal: goal)) {

                                    GoalCard(

                                        title: goal.title,

                                        deadline: goal.deadline.formatted(
                                            date: .abbreviated,
                                            time: .omitted
                                        ),

                                        energyImpact: "\(goal.eneryBalance) Energy",

                                        progress: Double(goal.progress) / 100,

                                        icon: "target"

                                    )

                                }
                                .buttonStyle(PlainButtonStyle())
                                .contextMenu {
                                    Button {
                                        goalToEdit = goal
                                    } label: {
                                        Label("Edit Goal", systemImage: "pencil")
                                    }
                                    
                                    Divider()
                                    
                                    Button(role: .destructive) {
                                        goalToDelete = goal
                                        showDeleteConfirmation = true
                                    } label: {
                                        Label("Delete Goal", systemImage: "trash")
                                    }
                                }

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
            .sheet(item: $goalToEdit) { goal in
                EditGoalView(
                    goal: goal,
                    onSave: { updatedTitle, updatedDeadline, updatedEnergy, updatedProgress in
                        // Replace with actual backend PATCH call during integration
                        // For now, update the local array for visual feedback
                        Task {

                            do {

                                try await authManager.updateGoal(

                                    goalId: goal.id,

                                    title: updatedTitle,

                                    deadline: updatedDeadline,

                                    energyBalance: updatedEnergy,

                                )

                                dismiss()

                            } catch {

                                print(error)

                            }

                        }                   }
                )
            }
            .alert(
                "Let Go of This Goal?",
                isPresented: $showDeleteConfirmation,
                presenting: goalToDelete
            ) { goal in
                Button("Cancel", role: .cancel) {
                    goalToDelete = nil
                }
                
                Button("Delete", role: .destructive) {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        Task {

                            do {

                                try await authManager.deleteGoal(
                                    goalId: goal.id
                                )

                            } catch {

                                print(error)

                            }

                        }
                    }
                    goalToDelete = nil
                }
            } message: { goal in
                Text("Removing \"\(goal.title)\" is a mindful choice. You can always create new goals when you're ready.")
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
