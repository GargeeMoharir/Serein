//
//  ContentView.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("isAuthenticated") private var isAuthenticated: Bool = false
    
    var body: some View {
        Group {
            if isAuthenticated {
                MainTabView()
            } else {
                OnboardingView()
            }
        }
    }
}

#Preview {
    ContentView()
}
