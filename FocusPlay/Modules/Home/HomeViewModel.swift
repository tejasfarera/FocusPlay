//
//  HomeViewModel.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import SwiftUI

@Observable
final class HomeViewModel {
    var showFocusMode = false
    
    @ObservationIgnored
    private var selectedMode: FocusMode = .work
    
    func onViewAppear() {
        checkPreviousActiveSession()
    }
    
    func onTapOfFocus(mode: FocusMode) {
        selectedMode = mode
        showFocusMode = true
    }
    
    func getFocusModeDependencyInjection() -> FocusModeViewModel.DependencyInjection {
        return .init(mode: selectedMode)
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
