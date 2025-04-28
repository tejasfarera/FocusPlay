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
    var badges: [String] = []
    
    init(mode: String, startTime: Date = Date()) {
        self.id = UUID()
        self.mode = mode
        self.startTime = startTime
        self.points = 0
    }
}

struct BadgeManager {
    static let trees = ["🌵", "🎄", "🌲", "🌳", "🌴"]
    static let leavesFungi = ["🍂", "🍁", "🍄"]
    static let animals = ["🐅", "🦅", "🐵", "🐝"]

    static func randomBadge() -> String {
        return (trees + leavesFungi + animals).randomElement() ?? "🍂"
    }
}

let appDateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .short
    return formatter
}()
