//
//  RoutineView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct RoutineView: View {
    @State private var routines = [
        ("Morning Stretch", true),
        ("Hydrate", true),
        ("Read 10 Pages", false),
        ("Evening Walk", false)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: AppSpacing.medium) {
                    ForEach($routines.indices, id: \.self) { index in
                        DashboardCard {
                            HStack {
                                Button(action: {
                                    withAnimation {
                                        routines[index].1.toggle()
                                    }
                                }) {
                                    Image(systemName: routines[index].1 ? "checkmark.circle.fill" : "circle")
                                        .font(.system(size: 24))
                                        .foregroundStyle(routines[index].1 ? Color.success : Color.textSecondary)
                                }
                                
                                Text(routines[index].0)
                                    .font(AppTypography.body)
                                    .foregroundStyle(routines[index].1 ? Color.textSecondary : Color.textPrimary)
                                    .strikethrough(routines[index].1, color: Color.textSecondary)
                                
                                Spacer()
                            }
                        }
                    }
                }
                .padding(AppSpacing.screenPadding)
            }
            .background(Color.appBackground)
            .navigationTitle("Daily Routines")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    RoutineView()
}
