//
//  User.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import Foundation

struct User: Codable {
    let id: Int
    let email: String
    let username: String
    let createdAt: String
}

struct LoginResponse: Codable {
    let message: String
    let user: User
    let token: String
}
