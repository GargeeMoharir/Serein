//
//  OnboardingView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct OnboardingView: View {
    
    @State private var currentPage = 0
    @State private var showLogin = false
    let pages = [
        ("Welcome to Serein", "A calm, emotionally intelligent life coordination platform.", "sparkles"),
        ("Find Your Balance", "Manage your goals, routines, and energy seamlessly.", "scale.3d"),
        ("Reflect & Grow", "Journal your thoughts and maintain emotional well-being.", "book.closed")
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack {
                    Spacer()
                    
                    TabView(selection: $currentPage) {
                        ForEach(0..<pages.count, id: \.self) { index in
                            VStack(spacing: AppSpacing.large) {
                                
                                ZStack {
                                    Circle()
                                        .fill(
                                            LinearGradient(
                                                colors: [Color.primaryPeach.opacity(0.3), Color.softRose.opacity(0.1)],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .frame(width: 160, height: 160)
                                    
                                    Image(systemName: pages[index].2)
                                        .font(.system(size: 60))
                                        .foregroundStyle(Color.softRose)
                                }
                                .padding(.bottom, AppSpacing.large)
                                
                                Text(pages[index].0)
                                    .font(AppTypography.largeTitle)
                                    .foregroundStyle(Color.textPrimary)
                                    .multilineTextAlignment(.center)
                                
                                Text(pages[index].1)
                                    .font(AppTypography.body)
                                    .foregroundStyle(Color.textSecondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, AppSpacing.extraLarge)
                            }
                            .tag(index)
                        }
                    }
                    .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                    
                    Spacer()
                    
                    // Custom Paging Indicator
                    HStack(spacing: AppSpacing.small) {
                        ForEach(0..<pages.count, id: \.self) { index in
                            Capsule()
                                .fill(currentPage == index ? Color.primaryPeach : Color.border)
                                .frame(width: currentPage == index ? 24 : 8, height: 8)
                                .animation(.spring(), value: currentPage)
                        }
                    }
                    .padding(.bottom, AppSpacing.extraLarge)
                    
                    // Get Started / Next Button
                    Button(action: {
                        if currentPage < pages.count - 1 {
                            withAnimation {
                                currentPage += 1
                            }
                        } else {
                            showLogin = true
                        }
                    }) {
                        Text(currentPage == pages.count - 1 ? "Get Started" : "Next")
                            .font(AppTypography.heading)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [Color.primaryPeach, Color.softRose],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
                            .shadow(color: Color.softRose.opacity(0.3), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal, AppSpacing.screenPadding)
                    .padding(.bottom, AppSpacing.large)
                }
            }
            .navigationDestination(isPresented: $showLogin) {
                LoginView()
            }
        }
    }
}

#Preview {
    OnboardingView()
}
