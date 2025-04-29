//
//  BadgeManager.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import Foundation

struct BadgeManager {
    static let trees: [Badge] = [
        .init(icon: "🌵"),
        .init(icon: "🎄"),
        .init(icon: "🌲"),
        .init(icon: "🌳"),
        .init(icon: "🌴")
    ]
    
    static let leavesFungi: [Badge] = [
        .init(icon: "🍂"),
        .init(icon: "🍁"),
        .init(icon: "🍄")
    ]
    
    static let animals:[Badge] = [
        .init(icon: "🐅"),
        .init(icon: "🦅"),
        .init(icon: "🐵"),
        .init(icon: "🐝")
    ]

    static func randomBadge() -> Badge {
        return (trees + leavesFungi + animals).randomElement() ?? .init(icon: "🍂")
    }
}
