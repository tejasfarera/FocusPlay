//
//  FocusView.swift
//  FocusPlay
//
//  Created by Tejas Farera   on 28/04/25.
//

import SwiftUI
import SwiftData

struct FocusModeView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @AppStorage("activeSessionID") private var activeSessionID: String?
    @AppStorage("activeSessionMode") private var activeSessionMode: FocusMode?
    @AppStorage("activeSessionStartTime") private var activeSessionStartTime: Double?
    @AppStorage("activeElapsedSeconds") private var activeElapsedSeconds: Int = 0
    
    @State private var timer: Timer?
    @State private var elapsedSeconds = 0
    @State private var points = 0
    @State private var badges: [Badge] = []
    
    let mode: FocusMode
    @State private var session: Session?
    
    var body: some View {
        VStack(spacing: 24) {
            Text(mode.rawValue)
                .font(.largeTitle)
                .bold()
            
            Text(formatTime(seconds: elapsedSeconds))
                .font(.system(size: 48, design: .monospaced))
                .padding()
            
            Text("Points: \(points)")
            ScrollView(.horizontal) {
                HStack {
                    ForEach(badges) { badge in
                        Text(badge.icon)
                            .font(.largeTitle)
                            .transition(.scale.combined(with: .opacity))
                    }
                }
            }
            
            Button("Stop Focusing") {
                stopSession()
            }
            .buttonStyle(.borderedProminent)
            .padding()
            
            
        }
        .onAppear {
            if let sessionID = activeSessionID, let startTime = activeSessionStartTime {
                resumeSession(sessionID: sessionID, startTime: startTime)
            } else {
                startSession()
            }
        }
        .onDisappear {
            stopTimer()
        }
    }
    
    func startSession() {
        let newSession = Session(mode: mode)
        modelContext.insert(newSession)
        session = newSession
        
        activeSessionID = newSession.id.uuidString
        activeSessionMode = mode
        activeSessionStartTime = newSession.startTime.timeIntervalSince1970
        activeElapsedSeconds = elapsedSeconds
        
        startTimer()
    }
    
    func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            elapsedSeconds += 1
            
            if elapsedSeconds % 12 == 0 {
                points += 1
                let badge = BadgeManager.randomBadge()
                
                withAnimation {
                    badges.append(badge)
                }
            }
            activeElapsedSeconds = elapsedSeconds // keep updating
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    func resumeSession(sessionID: String, startTime: Double) {
        do {
                let sessions = try modelContext.fetch(FetchDescriptor<Session>())
                if let existingSession = sessions.first(where: { $0.id.uuidString == sessionID }) {
                    session = existingSession
                    
                    elapsedSeconds = activeElapsedSeconds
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
        try? modelContext.save()
        
        // Clear storage
        activeSessionID = nil
        activeSessionStartTime = nil
        activeElapsedSeconds = 0
        activeSessionMode = nil
        
        dismiss()
    }
    
    func formatTime(seconds: Int) -> String {
        if seconds < 3600 {
            return String(format: "%02d:%02d", seconds / 60, seconds % 60)
        } else {
            return String(format: "%02d:%02d:%02d", seconds / 3600, (seconds % 3600) / 60, (seconds % 60))
        }
    }
}
