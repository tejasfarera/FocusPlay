//
//  FocusViewModel.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import SwiftUI
import SwiftData

@Observable
final class FocusModeViewModel {
    var timer: Timer?
    var elapsedSeconds = 0
    var points = 0
    var badges: [Badge] = []
    var session: Session?
    var dismissScreen: Bool = false
    
    @ObservationIgnored
    var swiftDataManager: SwiftDataManager?
    @ObservationIgnored
    let mode: FocusMode
    
    init(dependencyInjection: DependencyInjection) {
        self.mode = dependencyInjection.mode
    }
    
    func onViewAppear(modelContext: ModelContext) {
        onAssociatedScreenAppear(modelContext: modelContext)
        if let sessionID = UserDefaultManager.activeSessionID, let startTime = UserDefaultManager.activeSessionStartTime {
            resumeSession(sessionID: sessionID, startTime: startTime)
        } else {
            startSession()
        }
    }
    
    func startSession() {
        let newSession = Session(mode: mode)
        swiftDataManager?.add(newSession)
        session = newSession
        
        UserDefaultManager.activeSessionID = newSession.id.uuidString
        UserDefaultManager.activeSessionMode = mode
        UserDefaultManager.activeSessionStartTime = newSession.startTime.timeIntervalSince1970
        UserDefaultManager.activeElapsedSeconds = elapsedSeconds
        
        startTimer()
    }
    
    func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) {[weak self] _ in
            guard let self else { return }
            elapsedSeconds += 1
            
            if elapsedSeconds % 120 == 0 {
                points += 1
                let badge = BadgeManager.randomBadge()
                
                withAnimation {
                    self.badges.append(badge)
                }
            }
            UserDefaultManager.activeElapsedSeconds = elapsedSeconds // keep updating
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    func resumeSession(sessionID: String, startTime: Double) {
        do {
            let sessions = try swiftDataManager?.fetch(descriptor: FetchDescriptor<Session>()) ?? []
            if let existingSession = sessions.first(where: { $0.id.uuidString == sessionID }) {
                session = existingSession
                
                elapsedSeconds = UserDefaultManager.activeElapsedSeconds
                points = elapsedSeconds / 120
                
                badges = []
                for _ in 0..<points {
                    badges.append(BadgeManager.randomBadge())
                }
                
                startTimer()
            } else {
                startSession()
            }
        } catch {
            startSession()
        }
    }
    
    func stopSession() {
        stopTimer()
        session?.endTime = Date()
        session?.points = points
        session?.badges = badges
        swiftDataManager?.save()
        
        // Clear storage
        UserDefaultManager.activeSessionID = nil
        UserDefaultManager.activeSessionStartTime = nil
        UserDefaultManager.activeElapsedSeconds = 0
        UserDefaultManager.activeSessionMode = nil
        
        dismissScreen = true
    }
    
    func formatTime(seconds: Int) -> String {
        if seconds < 3600 {
            return String(format: "%02d:%02d", seconds / 60, seconds % 60)
        } else {
            return String(format: "%02d:%02d:%02d", seconds / 3600, (seconds % 3600) / 60, (seconds % 60))
        }
    }
    
}

extension FocusModeViewModel: SwiftDataOperations {
    func onAssociatedScreenAppear(modelContext: ModelContext) {
        self.swiftDataManager = .init(modelContext: modelContext)
    }
}

extension FocusModeViewModel {
    struct DependencyInjection {
        let mode: FocusMode
    }
}
