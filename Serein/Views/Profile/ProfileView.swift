//
//  ProfileView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct ProfileView: View {
    @AppStorage("isAuthenticated") private var isAuthenticated: Bool = true
    
    @EnvironmentObject var authManager: AuthManeger
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: AppSpacing.sectionSpacing) {
                    
                    // Profile Header
                    HStack(spacing: AppSpacing.large) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.primaryPeach.opacity(0.5), Color.softRose.opacity(0.5)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 80, height: 80)
                            
                            Text("GM")
                                .font(AppTypography.heading)
                                .foregroundStyle(Color.textPrimary)
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(authManager.currentUser?.username ?? "")
                                .font(AppTypography.largeTitle)
                                .foregroundStyle(Color.textPrimary)
                            
                            Text(authManager.currentUser?.email ?? "")
                                .font(AppTypography.body)
                                .foregroundStyle(Color.textSecondary)
                        }
                    }
                    
                    // Stats
                    HStack(spacing: AppSpacing.medium) {
                        statCard(title: "Current Streak", value: "12 Days", icon: "flame.fill")
                        statCard(title: "Goals Reached", value: "8", icon: "target")
                    }
                    
                    // Actions
                    VStack(spacing: AppSpacing.medium) {
                        SectionHeader(title: "Preferences")
                        
                        DashboardCard {
                            VStack(spacing: 0) {
                                NavigationLink(destination: SettingsView()) {
                                    actionRow(title: "Account Settings", icon: "gearshape")
                                }
                                
                                Divider().padding(.vertical, AppSpacing.small)
                                
                                NavigationLink(destination: JournalView()) {
                                    actionRow(title: "Journal Archive", icon: "book.pages")
                                }
                                
                                Divider().padding(.vertical, AppSpacing.small)
                                
                                Button(action: {
                                    // Placeholder for notifications toggle or settings
                                }) {
                                    actionRow(title: "Notifications", icon: "bell")
                                }
                            }
                        }
                    }
                    
                    // Logout
                    Button(action: {
                        withAnimation {
                            isAuthenticated = false
                        }
                    }) {
                        Text("Log Out")
                            .font(AppTypography.subheadline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.cardBackground)
                            .foregroundStyle(Color.danger)
                            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
                            .shadow(color: Color.shadow, radius: 5, x: 0, y: 2)
                    }
                }
                .padding(AppSpacing.screenPadding)
            }
            .background(Color.appBackground)
            .navigationBarTitleDisplayMode(.inline)
            .navigationTitle("Profile")
            .task {
                await authManager.fetchCurrentUser()
            }
        }
    }
    
    func statCard(title: String, value: String, icon: String) -> some View {
        DashboardCard {
            VStack(alignment: .leading, spacing: AppSpacing.small) {
                Image(systemName: icon)
                    .foregroundStyle(Color.primaryPeach)
                    .font(.system(size: 20))
                
                Text(value)
                    .font(AppTypography.heading)
                    .foregroundStyle(Color.textPrimary)
                
                Text(title)
                    .font(AppTypography.caption)
                    .foregroundStyle(Color.textSecondary)
            }
        }
    }
    
    func actionRow(title: String, icon: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(Color.softRose)
                .font(.system(size: 20))
                .frame(width: 30)
            
            Text(title)
                .font(AppTypography.body)
                .foregroundStyle(Color.textPrimary)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundStyle(Color.textSecondary)
                .font(.system(size: 14))
        }
    }
}

#Preview {
    ProfileView()
}
