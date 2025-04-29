//
//  SwiftDataManager.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import SwiftData

final class SwiftDataManager {
    private var modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func add<T: PersistentModel>(_ model: T) {
        modelContext.insert(model)
        try? modelContext.save()
    }
    
    func save() {
        try? modelContext.save()
    }
    
    func fetch<T: PersistentModel>(descriptor: FetchDescriptor<T> = FetchDescriptor<T>()) throws -> [T] {
        return try modelContext.fetch(descriptor)
    }
    
    func delete<T: PersistentModel>(_ model: T) {
        modelContext.delete(model)
        try? modelContext.save()
    }
}
