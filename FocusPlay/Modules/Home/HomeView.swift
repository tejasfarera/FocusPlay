//
//  HomeView.swift
//  FocusPlay
//
//  Created by Tejas Farera   on 28/04/25.
//

import SwiftUI
import SwiftData

enum FocusMode: String, CaseIterable {
    case work = "Work"
    case play = "Play"
    case rest = "Rest"
    case sleep = "Sleep"
}


class HomeViewModel: ObservableObject {
    var selectedMode: FocusMode = .work
}

struct HomeView: View {
    @StateObject var viewModel = HomeViewModel()
    @State private var showFocusMode = false
    @AppStorage("activeSessionMode") private var activeSessionMode: FocusMode?
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Text("Select Focus Mode")
                    .font(.largeTitle)
                    .bold()

                ForEach(FocusMode.allCases, id: \.self) { mode in
                    Button {
                        viewModel.selectedMode = mode
                        showFocusMode = true
                    } label: {
                        Text(mode.rawValue)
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
                FocusModeView(mode: viewModel.selectedMode)
                    .interactiveDismissDisabled(true)
            }
            .navigationBarHidden(true)
            .onAppear {
                if let activeSessionMode {
                    viewModel.selectedMode = activeSessionMode
                    showFocusMode = true
                }
            }
        }
    }
}


#Preview {
    HomeView()
        .modelContainer(for: [User.self, Session.self], inMemory: true)
}
