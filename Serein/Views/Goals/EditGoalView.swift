//
//  EditGoalView.swift
//  Serein
//
//  Created by Gargee Moharir on 15/05/26.
//

import SwiftUI

struct EditGoalView: View {
    
    // MARK: - Environment
    
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Goal Data (prefilled from existing goal)
    
    let goal: Goal
    
    // MARK: - Editable State
    
    @State private var title: String = ""
    @State private var deadline: Date = Date()
    @State private var selectedEnergy: String = "Balanced"
    @State private var progress: Double = 0
    @State private var isSaving: Bool = false
    @State private var appearAnimation: Bool = false
    
    // Validation
    @State private var showTitleError: Bool = false
    
    let energyOptions = ["Low", "Balanced", "High"]
    
    // MARK: - Callbacks
    
    /// Called when user taps Save with updated values.
    /// Replace with actual backend integration later.
    var onSave: ((String, Date, String, Int) -> Void)?
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: AppSpacing.large) {
                        
                        // MARK: - Title Section
                        titleSection
                            .opacity(appearAnimation ? 1 : 0)
                            .offset(y: appearAnimation ? 0 : 15)
                        
                        // MARK: - Deadline Section
                        deadlineSection
                            .opacity(appearAnimation ? 1 : 0)
                            .offset(y: appearAnimation ? 0 : 20)
                        
                        // MARK: - Energy Balance Section
                        energySection
                            .opacity(appearAnimation ? 1 : 0)
                            .offset(y: appearAnimation ? 0 : 25)
                        
                        // MARK: - Progress Section
//                        progressSection
//                            .opacity(appearAnimation ? 1 : 0)
//                            .offset(y: appearAnimation ? 0 : 30)
                        
                        Spacer()
                            .frame(height: AppSpacing.medium)
                    }
                    .padding(AppSpacing.screenPadding)
                }
            }
            .navigationTitle("Edit Goal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .font(AppTypography.subheadline)
                    .foregroundStyle(Color.textSecondary)
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        saveGoal()
                    } label: {
                        if isSaving {
                            ProgressView()
                                .scaleEffect(0.8)
                                .tint(Color.primaryPeach)
                        } else {
                            Text("Save")
                                .font(AppTypography.subheadline)
                                .fontWeight(.semibold)
                                .foregroundStyle(
                                    title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                                        ? Color.primaryPeach.opacity(0.4)
                                        : Color.primaryPeach
                                )
                        }
                    }
                    .disabled(isSaving)
                }
            }
            .onAppear {
                prefillData()
                withAnimation(.easeOut(duration: 0.6).delay(0.05)) {
                    appearAnimation = true
                }
            }
        }
    }
    
    // MARK: - Title Section
    
    private var titleSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            sectionLabel("Title")
            
            TextField("Goal title", text: $title)
                .font(AppTypography.body)
                .foregroundStyle(Color.textPrimary)
                .padding(.horizontal, AppSpacing.medium)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.cardBackground)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            showTitleError ? Color.danger.opacity(0.6) : Color.border,
                            lineWidth: 1
                        )
                )
                .animation(.easeInOut(duration: 0.2), value: showTitleError)
            
            if showTitleError {
                HStack(spacing: 4) {
                    Image(systemName: "exclamationmark.circle.fill")
                        .font(.system(size: 11))
                    Text("Title cannot be empty")
                        .font(AppTypography.caption)
                }
                .foregroundStyle(Color.danger)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }
    
    // MARK: - Deadline Section
    
    private var deadlineSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            sectionLabel("Deadline")
            
            HStack {
                Image(systemName: "calendar")
                    .font(.system(size: 16))
                    .foregroundStyle(Color.primaryPeach)
                
                DatePicker(
                    "",
                    selection: $deadline,
                    displayedComponents: .date
                )
                .labelsHidden()
                .font(AppTypography.body)
                .tint(Color.primaryPeach)
            }
            .padding(.horizontal, AppSpacing.medium)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.cardBackground)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.border, lineWidth: 1)
            )
        }
    }
    
    // MARK: - Energy Section
    
    private var energySection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.medium) {
            sectionLabel("Energy Balance")
            
            HStack(spacing: AppSpacing.small) {
                ForEach(energyOptions, id: \.self) { option in
                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            selectedEnergy = option
                        }
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: energyIcon(for: option))
                                .font(.system(size: 13))
                            
                            Text(option)
                                .font(AppTypography.caption)
                                .fontWeight(.medium)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(
                                    selectedEnergy == option
                                        ? Color.primaryPeach.opacity(0.15)
                                        : Color.cardBackground
                                )
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(
                                    selectedEnergy == option
                                        ? Color.primaryPeach.opacity(0.5)
                                        : Color.border,
                                    lineWidth: 1
                                )
                        )
                        .foregroundStyle(
                            selectedEnergy == option
                                ? Color.primaryPeach
                                : Color.textSecondary
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
        }
    }
    
    // MARK: - Progress Section
    
//    private var progressSection: some View {
//        VStack(alignment: .leading, spacing: AppSpacing.medium) {
//            HStack {
//                sectionLabel("Progress")
//                Spacer()
//                Text("\(Int(progress))%")
//                    .font(AppTypography.heading)
//                    .foregroundStyle(Color.primaryPeach)
//                    .contentTransition(.numericText())
//                    .animation(.easeInOut(duration: 0.2), value: Int(progress))
//            }
//            
//            // Custom slider
//            VStack(spacing: AppSpacing.small) {
//                GeometryReader { geometry in
//                    ZStack(alignment: .leading) {
//                        // Track
//                        Capsule()
//                            .fill(Color.border)
//                            .frame(height: 8)
//                        
//                        // Fill
//                        Capsule()
//                            .fill(
//                                LinearGradient(
//                                    colors: [Color.primaryPeach, Color.softRose],
//                                    startPoint: .leading,
//                                    endPoint: .trailing
//                                )
//                            )
//                            .frame(
//                                width: max(0, geometry.size.width * CGFloat(progress / 100)),
//                                height: 8
//                            )
//                        
//                        // Thumb
//                        Circle()
//                            .fill(.white)
//                            .frame(width: 24, height: 24)
//                            .shadow(color: Color.softRose.opacity(0.3), radius: 4, x: 0, y: 2)
//                            .overlay(
//                                Circle()
//                                    .fill(Color.primaryPeach)
//                                    .frame(width: 10, height: 10)
//                            )
//                            .offset(
//                                x: max(0, min(
//                                    geometry.size.width - 24,
//                                    geometry.size.width * CGFloat(progress / 100) - 12
//                                ))
//                            )
//                            .gesture(
//                                DragGesture(minimumDistance: 0)
//                                    .onChanged { value in
//                                        let newProgress = min(100, max(0, Double(value.location.x / geometry.size.width) * 100))
//                                        withAnimation(.interactiveSpring()) {
//                                            progress = newProgress.rounded()
//                                        }
//                                    }
//                            )
//                    }
//                }
//                .frame(height: 24)
//                
//                // Quick-set buttons
//                HStack(spacing: AppSpacing.small) {
//                    ForEach([0, 25, 50, 75, 100], id: \.self) { value in
//                        Button {
//                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
//                                progress = Double(value)
//                            }
//                        } label: {
//                            Text("\(value)%")
//                                .font(.system(size: 11, weight: .medium, design: .rounded))
//                                .padding(.horizontal, 10)
//                                .padding(.vertical, 6)
//                                .background(
//                                    Capsule()
//                                        .fill(
//                                            Int(progress) == value
//                                                ? Color.primaryPeach.opacity(0.15)
//                                                : Color.border.opacity(0.4)
//                                        )
//                                )
//                                .foregroundStyle(
//                                    Int(progress) == value
//                                        ? Color.primaryPeach
//                                        : Color.textSecondary
//                                )
//                        }
//                        .buttonStyle(PlainButtonStyle())
//                    }
//                    
//                    Spacer()
//                }
//            }
//            .padding(AppSpacing.medium)
//            .background(
//                RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius)
//                    .fill(Color.cardBackground)
//            )
//            .overlay(
//                RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius)
//                    .stroke(Color.border, lineWidth: 1)
//            )
//        }
//    }
    
    // MARK: - Helpers
    
    private func sectionLabel(_ text: String) -> some View {
        Text(text)
            .font(AppTypography.caption)
            .foregroundStyle(Color.textSecondary)
            .textCase(.uppercase)
            .tracking(1)
    }
    
    private func energyIcon(for option: String) -> String {
        switch option {
        case "Low": return "leaf"
        case "High": return "bolt.fill"
        default: return "scale.3d"
        }
    }
    
    private func prefillData() {
        title = goal.title
        deadline = goal.deadline
        selectedEnergy = goal.eneryBalance
        progress = Double(goal.progress)
    }
    
    private func saveGoal() {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        
        withAnimation(.easeInOut(duration: 0.25)) {
            showTitleError = trimmedTitle.isEmpty
        }
        
        guard !trimmedTitle.isEmpty else { return }
        
        isSaving = true
        
        // Visual loading placeholder — replace with backend call during integration
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            isSaving = false
            onSave?(trimmedTitle, deadline, selectedEnergy, Int(progress))
            dismiss()
        }
    }
}

#Preview {
    EditGoalView(
        goal: Goal(
            id: 1,
            title: "Launch Serein App",
            deadline: Date().addingTimeInterval(86400 * 14),
            eneryBalance: "High",
            progress: 65,
            createdAt: Date()
        )
    )
}
