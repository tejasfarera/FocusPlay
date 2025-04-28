//
//  HomeView.swift
//  FocusPlay
//
//  Created by Tejas Farera   on 28/04/25.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @State private var showFocusMode = false
    @State private var selectedMode = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Text("Select Focus Mode")
                    .font(.largeTitle)
                    .bold()

                ForEach(["Work", "Play", "Rest", "Sleep"], id: \.self) { mode in
                    Button {
                        selectedMode = mode
                        showFocusMode = true
                    } label: {
                        Text(mode)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }

                NavigationLink(destination: ProfileView()) {
                    Text("Go to Profile")
                        .bold()
                        .padding()
                }
            }
            .padding()
            .sheet(isPresented: $showFocusMode) {
                FocusModeView(mode: selectedMode)
            }
            .navigationBarHidden(true)
        }
    }
}


#Preview {
    HomeView()
        .modelContainer(for: [User.self, Session.self], inMemory: true)
}
