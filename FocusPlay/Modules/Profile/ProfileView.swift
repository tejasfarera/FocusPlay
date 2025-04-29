//
//  ProfileView.swift
//  FocusPlay
//
//  Created by Tejas Farera   on 28/04/25.
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    @Query var users: [User]
    @Query(sort: \Session.startTime, order: .reverse) var sessions: [Session]
    
    var totalPoints: Int {
        var sum: Int = 0
        sessions.forEach { sum += $0.points }
        return sum
    }

    var body: some View {
        VStack(spacing: 20) {
            if let user = users.first {
                if let imageData = user.imageData, let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .clipShape(Circle())
                        .frame(width: 120, height: 120)
                }

                Text(user.name)
                    .font(.title)
                    .bold()

                Text("Total Points: \(totalPoints)")
                    .font(.headline)

                Text("Badges:")
                ScrollView(.horizontal) {
                    HStack {
                        ForEach(badgeCollection(from: sessions), id: \.self) { badge in
                            Text(badge.icon)
                                .font(.largeTitle)
                        }
                    }
                }

                Divider()
            }
            
            Text("Recent Sessions")
                .font(.headline)

            List(sessions) { session in
                VStack(alignment: .leading) {
                    Text(session.mode)
                        .bold()
                    Text("Duration: \(sessionDuration(session: session))")
                    Text("Points: \(session.points)")
                    Text("Started: \(session.startTime, formatter: appDateFormatter)")
                }
            }
        }
        .padding()
    }

    func badgeCollection(from sessions: [Session]) -> [Badge] {
        sessions.flatMap { $0.badges }
    }

    func sessionDuration(session: Session) -> String {
        guard let end = session.endTime else { return "Ongoing" }
        let duration = Int(end.timeIntervalSince(session.startTime))
        return formatDuration(seconds: duration)
    }

    func formatDuration(seconds: Int) -> String {
        let h = seconds / 3600
        let m = (seconds % 3600) / 60
        let s = seconds % 60
        if h > 0 {
            return String(format: "%02d:%02d:%02d", h, m, s)
        } else {
            return String(format: "%02d:%02d", m, s)
        }
    }
}
