//
//  SettingsView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct SettingsView: View {
    @State private var notificationsEnabled = true
    @State private var darkModeEnabled = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("App Preferences").font(AppTypography.caption)) {
                    Toggle("Enable Notifications", isOn: $notificationsEnabled)
                        .tint(Color.primaryPeach)
                        .font(AppTypography.body)
                    
                    Toggle("Dark Mode", isOn: $darkModeEnabled)
                        .tint(Color.primaryPeach)
                        .font(AppTypography.body)
                }
                
                Section(header: Text("About").font(AppTypography.caption)) {
                    HStack {
                        Text("Version")
                            .font(AppTypography.body)
                        Spacer()
                        Text("1.0.0")
                            .font(AppTypography.body)
                            .foregroundStyle(Color.textSecondary)
                    }
                    
                    Button("Privacy Policy") {
                        // Action
                    }
                    .font(AppTypography.body)
                    .foregroundStyle(Color.textPrimary)
                    
                    Button("Terms of Service") {
                        // Action
                    }
                    .font(AppTypography.body)
                    .foregroundStyle(Color.textPrimary)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.appBackground)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SettingsView()
}
