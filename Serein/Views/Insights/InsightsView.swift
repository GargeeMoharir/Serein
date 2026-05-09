//
//  InsightsView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI
import Charts

struct InsightsView: View {
    
    @State private var selectedPeriod = "Weekly"
    let periods = ["Weekly", "Monthly"]
    
    // Sample Data
    let energyData = [
        (day: "Mon", energy: 60.0),
        (day: "Tue", energy: 80.0),
        (day: "Wed", energy: 40.0),
        (day: "Thu", energy: 90.0),
        (day: "Fri", energy: 70.0),
        (day: "Sat", energy: 85.0),
        (day: "Sun", energy: 50.0)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: AppSpacing.sectionSpacing) {
                    
                    // Header
                    HStack {
                        VStack(alignment: .leading, spacing: AppSpacing.small) {
                            Text("Insights")
                                .font(AppTypography.largeTitle)
                                .foregroundStyle(Color.textPrimary)
                        }
                        
                        Spacer()
                        
                        // Toggle
                        Picker("Period", selection: $selectedPeriod) {
                            ForEach(periods, id: \.self) {
                                Text($0)
                            }
                        }
                        .pickerStyle(.segmented)
                        .frame(width: 160)
                    }
                    
                    // Energy Trends Chart
                    NavigationLink(destination: InsightDetailView()) {
                        DashboardCard {
                            VStack(alignment: .leading, spacing: AppSpacing.medium) {
                                Text("Energy Trends")
                                    .font(AppTypography.heading)
                                    .foregroundStyle(Color.textPrimary)
                                
                                Chart {
                                    ForEach(energyData, id: \.day) { item in
                                        BarMark(
                                            x: .value("Day", item.day),
                                            y: .value("Energy", item.energy)
                                        )
                                        .foregroundStyle(
                                            LinearGradient(
                                                colors: [Color.primaryPeach, Color.softRose],
                                                startPoint: .bottom,
                                                endPoint: .top
                                            )
                                        )
                                        .cornerRadius(6)
                                    }
                                }
                                .frame(height: 200)
                                .chartXAxis {
                                    AxisMarks(values: .automatic) { _ in
                                        AxisValueLabel()
                                            .foregroundStyle(Color.textSecondary)
                                    }
                                }
                                .chartYAxis(.hidden)
                            }
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    // Burnout Indicator
                    NavigationLink(destination: InsightDetailView()) {
                        DashboardCard {
                            HStack(spacing: AppSpacing.medium) {
                                Image(systemName: "flame.fill")
                                    .font(.system(size: 32))
                                    .foregroundStyle(Color.primaryPeach)
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Burnout Risk: Low")
                                        .font(AppTypography.heading)
                                        .foregroundStyle(Color.textPrimary)
                                    
                                    Text("You’ve been pacing yourself well. Keep it up!")
                                        .font(AppTypography.caption)
                                        .foregroundStyle(Color.textSecondary)
                                }
                            }
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    // Emotional Balance
                    NavigationLink(destination: InsightDetailView()) {
                        DashboardCard {
                            VStack(alignment: .leading, spacing: AppSpacing.medium) {
                                Text("Emotional Balance")
                                    .font(AppTypography.heading)
                                    .foregroundStyle(Color.textPrimary)
                                
                                HStack(spacing: AppSpacing.small) {
                                    sentimentPill(sentiment: "Calm", color: Color.success)
                                    sentimentPill(sentiment: "Focused", color: Color.primaryPeach)
                                    sentimentPill(sentiment: "Grateful", color: Color.softRose)
                                }
                            }
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                .padding(AppSpacing.screenPadding)
            }
            .background(Color.appBackground)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    func sentimentPill(sentiment: String, color: Color) -> some View {
        Text(sentiment)
            .font(AppTypography.caption)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(color.opacity(0.15))
            .foregroundStyle(color.opacity(0.8)) // Darken text slightly
            .clipShape(Capsule())
    }
}

#Preview {
    InsightsView()
}
