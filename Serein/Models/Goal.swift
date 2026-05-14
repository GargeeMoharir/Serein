//
//  Goal.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import Foundation

struct Goal: Codable, Identifiable {
    let id: Int

     let title: String

     let deadline: Date

     let eneryBalance: String

     let progress: Int

     let createdAt: Date
}
