//
//  SectionHeader.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct SectionHeader: View {
    
    let title: String
    var subtitle: String? = nil
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil
    
    var body: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(AppTypography.heading)
                    .foregroundStyle(Color.textPrimary)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(AppTypography.caption)
                        .foregroundStyle(Color.textSecondary)
                }
            }
            
            Spacer()
            
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .font(AppTypography.subheadline)
                        .foregroundStyle(Color.softRose)
                }
            }
        }
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        SectionHeader(
            title: "Today's Focus",
            subtitle: "3 tasks remaining",
            actionTitle: "View All",
            action: {}
        )
        .padding()
    }
}
