//
//  AddGoalView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct AddGoalView: View {
    @State private var goalTitle = ""
    @State private var deadline = Date()
    @State private var selectedEnergy = "Balanced"
    let energyOptions = ["Low", "Balanced", "High"]
    
    @EnvironmentObject var authManager: AuthManeger
    @Environment(\.dismiss) private var dismiss
    
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Goal Title", text: $goalTitle)
                        .font(AppTypography.body)
                } header: {
                    Text("Details").font(AppTypography.caption)
                }
                
                Section {
                    DatePicker("Deadline", selection: $deadline, displayedComponents: .date)
                        .font(AppTypography.body)
                    
                    Picker("Energy Impact", selection: $selectedEnergy) {
                        ForEach(energyOptions, id: \.self) { option in
                            Text(option).tag(option)
                        }
                    }
                    .font(AppTypography.body)
                } header: {
                    Text("Planning").font(AppTypography.caption)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.appBackground)
            .navigationTitle("New Goal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {

                        Task {

                            do {

                                try await authManager.createGoal(

                                    title: goalTitle,

                                    deadline: deadline,

                                    eneryBalance: selectedEnergy

                                )

                                await MainActor.run {

                                    dismiss()

                                }

                            } catch {

                                print(error)

                            }

                        }

                    }
                    .font(AppTypography.subheadline)
                    .foregroundStyle(Color.primaryPeach)
                }
            }
        }
    }
}

#Preview {
    AddGoalView()
}
