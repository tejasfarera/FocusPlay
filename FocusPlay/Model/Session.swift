//
//  Session.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import Foundation
import SwiftData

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
