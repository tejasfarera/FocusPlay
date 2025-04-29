//
//  HomeView.swift
//  FocusPlay
//
//  Created by Tejas Farera   on 28/04/25.
//

import SwiftUI

struct HomeView: View {
    @State var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Text("Select Focus Mode")
                    .font(.largeTitle)
                    .bold()

                ForEach(FocusMode.allCases, id: \.self) { mode in
                    Button {
                        viewModel.onTapOfFocus(mode: mode)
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
            .sheet(isPresented: $viewModel.showFocusMode) {
                FocusModeView(dependencyInjection: viewModel.getFocusModeDependencyInjection())
                    .interactiveDismissDisabled(true)
            }
            .navigationBarHidden(true)
            .onAppear(perform: viewModel.onViewAppear)
        }
    }
}


#Preview {
    HomeView()
        .modelContainer(for: [User.self, Session.self], inMemory: true)
}
