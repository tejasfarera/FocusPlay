//
//  Protocols.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import SwiftData

protocol SwiftDataOperations {
    var swiftDataManager: SwiftDataManager? { get set }
    
    func onAssociatedScreenAppear(modelContext: ModelContext)
}
