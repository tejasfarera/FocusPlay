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
    
    @State var viewModel: FocusModeViewModel
    
    init(dependencyInjection: FocusModeViewModel.DependencyInjection) {
        _viewModel = .init(wrappedValue: .init(dependencyInjection: dependencyInjection))
    }
    
    var body: some View {
        VStack(spacing: 24) {
            Text(viewModel.mode.rawValue)
                .font(.largeTitle)
                .bold()
            
            Text(viewModel.formatTime(seconds: viewModel.elapsedSeconds))
                .font(.system(size: 48, design: .monospaced))
                .padding()
            
            Text("Points: \(viewModel.points)")
            ScrollView(.horizontal) {
                HStack {
                    ForEach(viewModel.badges) { badge in
                        Text(badge.icon)
                            .font(.largeTitle)
                            .transition(.scale.combined(with: .opacity))
                    }
                }
            }
            
            Button("Stop Focusing") {
                viewModel.stopSession()
            }
            .buttonStyle(.borderedProminent)
            .padding()
            
            
        }
        .onAppear {
            viewModel.onViewAppear(modelContext: modelContext)
        }
        .onDisappear {
            viewModel.stopTimer()
        }
        .onChange(of: viewModel.dismissScreen) { _, _ in
            if viewModel.dismissScreen {
                dismiss()
            }
        }
    }
}

#Preview {
    FocusModeView(dependencyInjection: .init(mode: .work))
}


