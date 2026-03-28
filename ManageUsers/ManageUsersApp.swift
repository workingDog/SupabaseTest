//
//  ManageUsersApp.swift
//  ManageUsers
//
//  Created by Ringo Wathelet on 2026/03/23.
//

import SwiftUI


/*
 https://github.com/supabase/supabase/tree/master/examples/user-management/swift-user-management
 
 https://github.com/supabase/supabase/tree/master/examples/user-management/swift-user-management
 
 https://supabase.com/docs/reference/swift/select
 
 
 */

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
