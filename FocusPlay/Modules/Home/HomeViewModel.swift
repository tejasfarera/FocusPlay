//
//  HomeViewModel.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import SwiftUI

@Observable
class HomeViewModel {
    var showFocusMode = false
    
    @ObservationIgnored
    var selectedMode: FocusMode = .work
    
    func onViewAppear() {
        checkPreviousActiveSession()
    }
    
    func onTapOfFocus(mode: FocusMode) {
        selectedMode = mode
        showFocusMode = true
    }
    
    private func checkPreviousActiveSession() {
        guard let activeSessionModeString = UserDefaults.standard.object(forKey: "activeSessionMode") as? String,
              let activeSessionMode = FocusMode(rawValue: activeSessionModeString) else {
            return
        }
        
        selectedMode = activeSessionMode
        showFocusMode = true
    }
}
