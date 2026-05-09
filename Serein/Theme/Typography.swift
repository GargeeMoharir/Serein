//
//  Typography.swift
//  Serein
//
//  Created by Gargee Moharir on 09/05/26.
//

import SwiftUI

struct AppTypography {
    
    // MARK: - Large Titles
    
    static let largeTitle = Font.system(
        size: 34,
        weight: .bold,
        design: .rounded
    )
    
    // MARK: - Titles
    
    static let title = Font.system(
        size: 28,
        weight: .semibold,
        design: .rounded
    )
    
    // MARK: - Headings
    
    static let heading = Font.system(
        size: 22,
        weight: .semibold,
        design: .rounded
    )
    
    // MARK: - Body
    
    static let body = Font.system(
        size: 17,
        weight: .regular,
        design: .rounded
    )
    
    // MARK: - Subheadline
    
    static let subheadline = Font.system(
        size: 15,
        weight: .medium,
        design: .rounded
    )
    
    // MARK: - Caption
    
    static let caption = Font.system(
        size: 13,
        weight: .regular,
        design: .rounded
    )
}
