//
//  SereinApp.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

@main
struct SereinApp: App {
    var body: some Scene {
        
        @StateObject var authManager = AuthManeger()
        
        WindowGroup {
            ContentView()
                .environmentObject(authManager)
        }
    }
}
