//
//  AppView.swift
//  ManageUsers
//
//  Created by Ringo Wathelet on 2026/03/30.
//
import Foundation
import Supabase
import SwiftUI
import Auth


struct AppView: View {
    @Environment(SupabaseManager.self) private var dbManager

    var body: some View {
        Group {
            if dbManager.isSignedIn {
                ProfileView()
            } else {
                SignInView()
            }
        }
    }
}
