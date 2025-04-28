//
//  Item.swift
//  FocusPlay
//
//  Created by Tejas Farera   on 28/04/25.
//

import Foundation
import SwiftData

@Model
class User {
    var name: String
    var imageData: Data?
    var totalPoints: Int
    var sessions: [Session] = []
    
    init(name: String, imageData: Data? = nil, totalPoints: Int = 0) {
        self.name = name
        self.imageData = imageData
        self.totalPoints = totalPoints
    }
}


@Model
class Session {
    var id: UUID
    var mode: String
    var startTime: Date
    var endTime: Date?
    var points: Int
    var badges: [Badge] = []
    
    init(mode: FocusMode, startTime: Date = Date()) {
        self.id = UUID()
        self.mode = mode.rawValue
        self.startTime = startTime
        self.points = 0
    }
}

struct Badge: Identifiable, Codable, Hashable {
    var id = UUID()
    let icon: String
}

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

let appDateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .short
    return formatter
}()
