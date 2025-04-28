//
//  ProfileInputView.swift
//  FocusPlay
//
//  Created by Tejas Farera on 29/04/25.
//

import SwiftUI
import PhotosUI

struct ProfileInputView: View {
    @AppStorage("isUserPresent") private var isUserPresent: Bool = false
    @Environment(\.modelContext) private var modelContext
    @State private var name: String = ""
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImageData: Data?
    
    var body: some View {
        VStack(spacing: 30) {
            
            Text("Set Up Your Profile")
                .font(.largeTitle)
                .bold()
            
            PhotosPicker(
                selection: $selectedItem,
                matching: .images,
                photoLibrary: .shared()) {
                    if let data = selectedImageData, let uiImage = UIImage(data: data) {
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
                .onChange(of: selectedItem, { _, newItem in
                    Task {
                        if let data = try? await newItem?.loadTransferable(type: Data.self) {
                            selectedImageData = data
                        }
                    }
                })
            
            TextField("Enter your name", text: $name)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
                .padding(.horizontal)
            
            Button(action: saveProfile) {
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
        .padding()
    }
    
    func saveProfile() {
        let user = User(name: name, imageData: selectedImageData)
        modelContext.insert(user)
        isUserPresent = true
        
    }
}
