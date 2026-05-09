//
//  EnergyWidget.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct EnergyWidget: View {
    
    let energyLevel: Double // 0.0 to 1.0
    
    var body: some View {
        DashboardCard {
            HStack(spacing: AppSpacing.large) {
                
                // Custom circular visualization
                ZStack {
                    Circle()
                        .stroke(Color.border, lineWidth: 8)
                        .frame(width: 80, height: 80)
                    
                    Circle()
                        .trim(from: 0.0, to: CGFloat(energyLevel))
                        .stroke(
                            LinearGradient(
                                colors: [Color.primaryPeach, Color.softRose],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            style: StrokeStyle(lineWidth: 8, lineCap: .round)
                        )
                        .rotationEffect(Angle(degrees: -90))
                        .frame(width: 80, height: 80)
                        .animation(.spring(response: 0.8, dampingFraction: 0.7), value: energyLevel)
                    
                    VStack(spacing: 2) {
                        Text("\(Int(energyLevel * 100))")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundStyle(Color.textPrimary)
                        Text("Energy")
                            .font(.system(size: 10, weight: .medium, design: .rounded))
                            .foregroundStyle(Color.textSecondary)
                    }
                }
                
                VStack(alignment: .leading, spacing: AppSpacing.small) {
                    Text("Current State")
                        .font(AppTypography.subheadline)
                        .foregroundStyle(Color.textSecondary)
                    
                    Text(energyMessage)
                        .font(AppTypography.heading)
                        .foregroundStyle(Color.textPrimary)
                        .lineLimit(2)
                }
                
                Spacer()
            }
        }
    }
    
    private var energyMessage: String {
        if energyLevel > 0.8 {
            return "Thriving & Focused"
        } else if energyLevel > 0.5 {
            return "Stable & Steady"
        } else {
            return "Rest Recommended"
        }
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        EnergyWidget(energyLevel: 0.65)
            .padding()
    }
}
