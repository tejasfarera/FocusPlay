//
//  UserDefaultManager.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import Foundation

class UserDefaultManager {
    
    private static let defaults = UserDefaults.standard

    static var activeSessionID: String? {
        get {
            defaults.string(forKey: "activeSessionID")
        }
        set {
            defaults.set(newValue, forKey: "activeSessionID")
        }
    }

    static var activeSessionMode: FocusMode? {
        get {
            guard let value = defaults.string(forKey: "activeSessionMode") else { return nil }
            return FocusMode(rawValue: value)
        }
        set {
            defaults.set(newValue?.rawValue, forKey: "activeSessionMode")
        }
    }
    
    static var activeSessionStartTime: Double? {
        get {
            defaults.double(forKey: "activeSessionStartTime")
        }
        set {
            defaults.set(newValue, forKey: "activeSessionStartTime")
        }
    }
    
    static var activeElapsedSeconds: Int {
        get {
            defaults.integer(forKey: "activeElapsedSeconds")
        }
        set {
            defaults.set(newValue, forKey: "activeElapsedSeconds")
        }
    }
    
    static var isUserPresent: Bool {
        get {
            defaults.bool(forKey: "isUserPresent")
        }
        set {
            defaults.set(newValue, forKey: "isUserPresent")
        }
    }
}
