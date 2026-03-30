//
//  AppView1.swift
//  ManageUsers
//
//  Created by Ringo Wathelet on 2026/03/23.
//
import Foundation
import Supabase
import SwiftUI
import Auth


struct AppView1: View {
    @Environment(SupabaseManager.self) private var dbManager
    
    @State private var isAuthenticated = false
    
    var body: some View {
        Group {
            if isAuthenticated {
                ProfileView()
            } else {
                AuthView()
            }
        }
        .task {
            for await state in dbManager.supabase.auth.authStateChanges {
                if [.initialSession, .signedIn, .signedOut].contains(state.event) {
                    isAuthenticated = state.session != nil
                }
            }
        }
    }
}

