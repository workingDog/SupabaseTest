//
//  ManageUsersApp.swift
//  ManageUsers
//
//  Created by Ringo Wathelet on 2026/03/23.
//

import SwiftUI


@main
struct ManageUsersApp: App {
    @State private var dbManager = SupabaseManager()
    
    var body: some Scene {
        WindowGroup {
            AppView()
                .environment(dbManager)
        }
    }
}
