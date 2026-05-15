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
    
    @Published var goals: [Goal] = []
    
    @Published var token: String? =
        UserDefaults.standard.string(
            forKey: "jwtToken"
        )
    
    var isLoggedIn: Bool {
        return token != nil
    }
    
    func saveToken(_ token: String) {

        UserDefaults.standard.set(
            token,
            forKey: "jwtToken"
        )

        self.token = token

    }
    
    func logout() {

        UserDefaults.standard.removeObject(
            forKey: "jwtToken"
        )

        self.token = nil

        self.currentUser = nil

    }
    
    func fetchCurrentUser() async {
        
        guard let url = URL(string: "http://localhost:3000/users/me") else { return }
        
        var request = URLRequest(url: url)
        
        request.httpMethod = "GET"
        
        request.setValue(
            "Bearer \(token ?? "")",
            forHTTPHeaderField: "Authorization"
        )
        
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
    
    func login(email: String, password: String) async throws {
        guard let url = URL(string: "http://localhost:3000/users/login") else { return }
        
        var request = URLRequest(url: url)
        
        request.httpMethod = "POST"
        
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: String] = [
            "email": email,
            "password": password
        ]
        
        request.httpBody = try? JSONEncoder().encode(body)
        
        let (data, _) = try await URLSession.shared.data(for: request)
        
        let response = try JSONDecoder().decode(LoginResponse.self, from: data)
        
        DispatchQueue.main.async {
            self.saveToken(response.token)
            
            self.currentUser = response.user
        }
    }
    
    func signup(email: String, password: String) async throws {
        guard let url = URL(string: "http://localhost:3000/users") else { return }
        
        var request = URLRequest(url: url)
        
        request.httpMethod = "POST"
        
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: String] = [
            "email": email,
            "password": password
        ]
        
        request.httpBody = try? JSONEncoder().encode(body)
        
        let (_, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else { return }

        if httpResponse.statusCode != 201 {
            throw URLError(.badServerResponse)
        }
    }
    
    func createGoal(

        title: String,
        deadline: Date,
        eneryBalance: String

    ) async throws {

        guard let token = token else {
            return
        }

        guard let url = URL(
            string: "http://localhost:3000/goals"
        ) else {
            return
        }


        var request = URLRequest(url: url)

        request.httpMethod = "POST"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        request.setValue(
            "Bearer \(token)",
            forHTTPHeaderField: "Authorization"
        )


        let body: [String: Any] = [

            "title": title,

            "deadline": ISO8601DateFormatter().string(
                from: deadline
            ),

            "eneryBalance": eneryBalance

        ]


        request.httpBody = try JSONSerialization.data(
            withJSONObject: body
        )


        let (_, response) = try await URLSession.shared.data(
            for: request
        )


        guard let httpResponse = response as? HTTPURLResponse else {
            return
        }


        if httpResponse.statusCode != 201 {

            throw URLError(.badServerResponse)

        }
        
        try await fetchGoals()

    }
    
    func fetchGoals() async throws {

        guard let token = token else {
            return
        }

        guard let url = URL(
            string: "http://localhost:3000/goals"
        ) else {
            return
        }

        var request = URLRequest(url: url)

        request.httpMethod = "GET"

        request.setValue(
            "Bearer \(token)",
            forHTTPHeaderField: "Authorization"
        )


        let (data, _) = try await URLSession.shared.data(
            for: request
        )


        let decoder = JSONDecoder()

        decoder.dateDecodingStrategy = .iso8601


        let fetchedGoals = try decoder.decode(
            [Goal].self,
            from: data
        )


        await MainActor.run {

            self.goals = fetchedGoals

        }

    }
    
    func deleteGoal(goalId: Int) async throws {

        guard let token = token else {
            return
        }

        guard let url = URL(
            string: "http://localhost:3000/goals/\(goalId)"
        ) else {
            return
        }

        var request = URLRequest(url: url)

        request.httpMethod = "DELETE"

        request.setValue(
            "Bearer \(token)",
            forHTTPHeaderField: "Authorization"
        )


        let (_, response) = try await URLSession.shared.data(
            for: request
        )


        guard let httpResponse = response as? HTTPURLResponse else {
            return
        }


        if httpResponse.statusCode != 200 {

            throw URLError(.badServerResponse)

        }


        try await fetchGoals()

    }
    
    func updateGoal(

        goalId: Int,

        title: String,

        deadline: Date,

        energyBalance: String,

    ) async throws {

        guard let token = token else {
            return
        }

        guard let url = URL(
            string: "http://localhost:3000/goals/\(goalId)"
        ) else {
            return
        }

        var request = URLRequest(url: url)

        request.httpMethod = "PATCH"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        request.setValue(
            "Bearer \(token)",
            forHTTPHeaderField: "Authorization"
        )

        let body: [String: Any] = [

            "title": title,

            "deadline": ISO8601DateFormatter().string(
                from: deadline
            ),

            "eneryBalance": energyBalance,

//            "progress": progress

        ]

        request.httpBody = try JSONSerialization.data(
            withJSONObject: body
        )

        let (_, response) = try await URLSession.shared.data(
            for: request
        )

        guard let httpResponse = response as? HTTPURLResponse else {
            return
        }

        if httpResponse.statusCode != 200 {

            throw URLError(.badServerResponse)

        }

        try await fetchGoals()

    }
}
