//
//  Untitled.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import SwiftUI
import PhotosUI
import SwiftData

@Observable
final class ProfileInputViewModel {
    var name: String = ""
    var selectedItem: PhotosPickerItem?
    var selectedImageData: Data?
    
    @ObservationIgnored
    var swiftDataManager: SwiftDataManager?
    
    init() { }
    
    func saveProfile() {
        let user = User(name: name, imageData: selectedImageData)
        swiftDataManager?.add(user)
        UserDefaults.standard.set(true, forKey: "isUserPresent")
    }
}

extension ProfileInputViewModel: SwiftDataOperations {
    func onAssociatedScreenAppear(modelContext: ModelContext) {
        self.swiftDataManager = .init(modelContext: modelContext)
    }
}
