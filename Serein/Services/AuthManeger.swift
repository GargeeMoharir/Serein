//
//  AuthManeger.swift
//  Serein
//
//  Created by Gargee Moharir on 13/05/26.
//

import Foundation
import Combine

final class AuthManeger: ObservableObject {
    
    @Published var currentUser: User?
    
    @Published var token: String? =
        UserDefaults.standard.string(
            forKey: "jwtToken"
        )
    
    var isLoggedIn: Bool {
        return token != nil
    }
    
    func fetchCurrentUser() async {
        
        guard let url = URL(string: "http://localhost:3000/users/me") else { return }
        
        var request = URLRequest(url: url)
        
        request.httpMethod = "GET"
        
        request.setValue(
            "Bearer \(token ?? "")",
            forHTTPHeaderField: "Authorization"
        )
        
        print(request.allHTTPHeaderFields ?? [:])
        
        do {
            let(data, _) = try await URLSession.shared.data(for: request)
            
            let user = try JSONDecoder().decode(User.self, from: data)
            
            DispatchQueue.main.async {
                self.currentUser = user
            }
        }
        catch {
            print(error)
        }
    }
}
