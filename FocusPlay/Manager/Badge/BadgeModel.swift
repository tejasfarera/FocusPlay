//
//  BadgeModel.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import Foundation

struct Badge: Identifiable, Codable, Hashable {
    var id = UUID()
    let icon: String
}
