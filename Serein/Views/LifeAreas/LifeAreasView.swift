//
//  LifeAreasView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct LifeAreasView: View {
    
    let columns = [
        GridItem(.flexible(), spacing: AppSpacing.medium),
        GridItem(.flexible(), spacing: AppSpacing.medium)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: AppSpacing.sectionSpacing) {
                    
                    // Header
                    VStack(alignment: .leading, spacing: AppSpacing.small) {
                        Text("Life Balance")
                            .font(AppTypography.largeTitle)
                            .foregroundStyle(Color.textPrimary)
                        
                        Text("Overall, your life is in a good state.")
                            .font(AppTypography.body)
                            .foregroundStyle(Color.textSecondary)
                    }
                    
                    // Grid
                    LazyVGrid(columns: columns, spacing: AppSpacing.medium) {
                        NavigationLink(destination: LifeAreaDetailView(title: "Academics", icon: "book.closed")) {
                            LifeAreaCard(title: "Academics", icon: "book.closed", balance: 0.8)
                        }.buttonStyle(PlainButtonStyle())
                        
                        NavigationLink(destination: LifeAreaDetailView(title: "Health", icon: "heart")) {
                            LifeAreaCard(title: "Health", icon: "heart", balance: 0.4)
                        }.buttonStyle(PlainButtonStyle())
                        
                        NavigationLink(destination: LifeAreaDetailView(title: "Career", icon: "briefcase")) {
                            LifeAreaCard(title: "Career", icon: "briefcase", balance: 0.9)
                        }.buttonStyle(PlainButtonStyle())
                        
                        NavigationLink(destination: LifeAreaDetailView(title: "Spirituality", icon: "sparkles")) {
                            LifeAreaCard(title: "Spirituality", icon: "sparkles", balance: 0.2)
                        }.buttonStyle(PlainButtonStyle())
                        
                        NavigationLink(destination: LifeAreaDetailView(title: "Relationships", icon: "person.2")) {
                            LifeAreaCard(title: "Relationships", icon: "person.2", balance: 0.6)
                        }.buttonStyle(PlainButtonStyle())
                        
                        NavigationLink(destination: LifeAreaDetailView(title: "Finances", icon: "banknote")) {
                            LifeAreaCard(title: "Finances", icon: "banknote", balance: 0.5)
                        }.buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(AppSpacing.screenPadding)
            }
            .background(Color.appBackground)
            .navigationBarTitleDisplayMode(.inline)
            .navigationTitle("Life Areas")
        }
    }
}

#Preview {
    LifeAreasView()
}
