//
//  SignInView.swift
//  ManageUsers
//
//  Created by Ringo Wathelet on 2026/03/30.
//
import Foundation
import Supabase
import SwiftUI
import Auth


struct SignInView: View {
    @Environment(SupabaseManager.self) private var dbManager
    
    @State private var email: String = ""
    @State private var password: String = ""
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 40) {
                Text("Supabase AUTH test")
                    .font(.title)
                    .bold()
                
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Enter your email below:")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        TextField("Enter your email", text: $email)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Enter your password below:")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        SecureField("Enter your password", text: $password)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                }
                
                VStackLayout(spacing: 10) {
                    Button(action: {
                        Task {
                            do {
                                try await dbManager.signIn(email: email, password: password)
                            } catch {
                                print("Login failed: \(error.localizedDescription)")
                            }
                        }
                    }) {
                        Text("Login using Supabase")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(8)
                    }
                    
                    NavigationLink(destination: RegisterView()) {
                        Text("Register")
                            .font(.subheadline)
                    }
                    
                }
            }
            .padding()
        }
    }
}

