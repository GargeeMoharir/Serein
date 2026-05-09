//
//  FloatingActionButton.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct FloatingActionButton: View {
    
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 24, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 60, height: 60)
                .background(
                    LinearGradient(
                        colors: [Color.primaryPeach, Color.softRose],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(Circle())
                .shadow(color: Color.softRose.opacity(0.3), radius: 10, x: 0, y: 5)
        }
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        FloatingActionButton(icon: "plus", action: {})
    }
}
