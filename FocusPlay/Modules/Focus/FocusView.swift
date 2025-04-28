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

    @State private var timer: Timer?
    @State private var elapsedSeconds = 0
    @State private var points = 0
    @State private var badges: [String] = []
    
    let mode: String
    @State private var session: Session?

    var body: some View {
        VStack(spacing: 24) {
            Text(mode)
                .font(.largeTitle)
                .bold()

            Text(formatTime(seconds: elapsedSeconds))
                .font(.system(size: 48, design: .monospaced))
                .padding()

            Text("Points: \(points)")
            ScrollView(.horizontal) {
                HStack {
                    ForEach(badges, id: \.self) { badge in
                        Text(badge).font(.largeTitle)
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
            startSession()
        }
        .onDisappear {
            stopTimer()
        }
    }

    func startSession() {
        let newSession = Session(mode: mode)
        modelContext.insert(newSession)
        session = newSession
        startTimer()
    }

    func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            elapsedSeconds += 1

            if elapsedSeconds % 10 == 0 {
                points += 1
                let badge = BadgeManager.randomBadge()
                badges.append(badge)
            }
        }
    }

    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    func stopSession() {
        stopTimer()
        session?.endTime = Date()
        session?.points = points
        session?.badges = badges
        try? modelContext.save()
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
