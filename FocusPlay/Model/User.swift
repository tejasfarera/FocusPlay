//
//  User.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import Foundation
import SwiftData

@Model
class User {
    var name: String
    var imageData: Data?
    
    init(name: String, imageData: Data? = nil) {
        self.name = name
        self.imageData = imageData
    }
}
