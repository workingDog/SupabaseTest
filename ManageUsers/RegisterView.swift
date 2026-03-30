//
//  RegisterView.swift
//  ManageUsers
//
//  Created by Ringo Wathelet on 2026/03/30.
//
import Foundation
import Supabase
import SwiftUI
import Auth


struct RegisterView: View {
    @Environment(SupabaseManager.self) private var dbManager
    
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var isLoading = false
    @State private var showError = false
    @State private var errorMessage: String = ""
    
    var body: some View {
        VStack(spacing: 40) {
            Text("Register to Supabase")
                .font(.title)
                .bold()
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading) {
                    Text("Enter email below:")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    TextField("Enter email", text: $email)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                VStack(alignment: .leading) {
                    Text("Enter password below:")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    SecureField("Enter password", text: $password)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    SecureField("Re-enter password", text: $confirmPassword)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
            }
            Button(action: {
                Task {
                    do {
                        isLoading = true
                        try await dbManager.register(email: email, password: password)
                        isLoading = false
                    }catch {
                        isLoading = false
                        errorMessage = error.localizedDescription
                        print("Registration failed: \(error.localizedDescription)")
                        showError = true
                    }
                }
            }) {
                HStack {
                    if isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .scaleEffect(0.8)
                    } else {
                        Text("Signup using Supabase")
                    }
                }
                .font(.headline)
                .foregroundColor(.white)
                .padding()
                .background(Color.blue)
                .cornerRadius(8)
            }
        }
        .alert("Registration failed!", isPresented: $showError) {
            Button("OK") {
                showError = false
            }
        } message: {
            Text("\(errorMessage)")
        }
        .padding()
    }
}
