//
//  Supabase.swift
//  ManageUsers
//
//  Created by Ringo Wathelet on 2026/03/23.
//
import Foundation
import Supabase


@Observable
final class SupabaseManager {
    let supabase: SupabaseClient
    
    var isSignedIn: Bool = false
    var currentUser: User?
    
    init() {
        if let dburl = KeychainInterface.getPassword(account: "ringow.supabase.supabaseURL"),
           let dbkey = KeychainInterface.getPassword(account: "ringow.supabase.supabaseKey") {
            self.supabase = SupabaseClient(supabaseURL: URL(string: dburl)!, supabaseKey: dbkey)
            // print("---> SupabaseManager dburl: \(dburl)  dbkey: \(dbkey)")
            Task {
                await checkAuthStatus()
            }
        } else {
            self.supabase = SupabaseClient(supabaseURL: URL(string: "")!, supabaseKey: "")
            // setSupabaseSecrets()
            fatalError("SupabaseClient fail to init")
        }
    }
    
    func checkAuthStatus() async {
        do {
            let session = try await supabase.auth.session
            let user = session.user
            self.currentUser = user
            self.isSignedIn = true
            // print("----> currentUser: \(currentUser.debugDescription)")
        } catch {
            self.isSignedIn = false
            self.currentUser = nil
        }
    }
    
    func resetPassword(email: String) async throws {
        try await supabase.auth.resetPasswordForEmail(email)
    }
    
    func signOut() async {
        do {
            try await supabase.auth.signOut()
            self.currentUser = nil
            self.isSignedIn = false
        } catch {
            print("----> Sign out error: \(error)")
        }
    }
    
    func signIn(email: String, password: String) async throws {
        let response = try await supabase.auth.signIn(email: email, password: password)
        self.currentUser = response.user
        self.isSignedIn = true
    }
    
    func register(email: String, password: String) async throws {
        let response = try await supabase.auth.signUp(email: email, password: password)
        self.currentUser = response.user
        self.isSignedIn = true
    }
    
    // for testing, do this only once with the real data, then remove
    func setSupabaseSecrets() {
        do {
            try KeychainInterface.savePassword(
                password: "https://xxx.supabase.co",
                account: "ringow.supabase.supabaseURL")
            try KeychainInterface.savePassword(
                password: "sb_xxx",
                account: "ringow.supabase.supabaseKey")
            
            print("done Keychain")
        } catch {
            print(error)
        }
    }
}
