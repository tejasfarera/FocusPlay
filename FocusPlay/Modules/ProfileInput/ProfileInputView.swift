//
//  ProfileInputView.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import SwiftUI
import PhotosUI
import SwiftData
import Foundation


struct ProfileInputView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = ProfileInputViewModel()
    
    var body: some View {
        VStack(spacing: 30) {
            
            Text("Set Up Your Profile")
                .font(.largeTitle)
                .bold()
            
            PhotosPicker(
                selection: $viewModel.selectedItem,
                matching: .images,
                photoLibrary: .shared()) {
                    if let data = viewModel.selectedImageData, let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.blue, lineWidth: 2))
                            .shadow(radius: 5)
                    } else {
                        Circle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 120, height: 120)
                            .overlay(
                                Text("Select\nPhoto")
                                    .foregroundColor(.blue)
                                    .multilineTextAlignment(.center)
                            )
                    }
                }
                .onChange(of: viewModel.selectedItem, { _, newItem in
                    Task {
                        if let data = try? await newItem?.loadTransferable(type: Data.self) {
                            viewModel.selectedImageData = data
                        }
                    }
                })
            
            TextField("Enter your name", text: $viewModel.name)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
                .padding(.horizontal)
            
            Button(action: viewModel.saveProfile) {
                Text("Save Profile")
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(.horizontal)
            }
            .padding(.top, 20)
            
            Spacer()
        }
        .onAppear{
            viewModel.onAssociatedScreenAppear(modelContext: modelContext)
        }
        .padding()
    }
}

#Preview {
    ProfileInputView()
}
