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
    
    init() {
        if let dburl = KeychainInterface.getPassword(account: "ringow.supabase.supabaseURL"),
           let dbkey = KeychainInterface.getPassword(account: "ringow.supabase.supabaseKey") {
            self.supabase = SupabaseClient(supabaseURL: URL(string: dburl)!, supabaseKey: dbkey)
        } else {
            self.supabase = SupabaseClient(supabaseURL: URL(string: "")!, supabaseKey: "")
            fatalError("SupabaseClient fail to init")
        }
        
//        self.supabase = SupabaseClient(supabaseURL: URL(string: "https://xxx.supabase.co")!, supabaseKey: "sb_xxx")
//        setSupabaseSecrets()
    }
    
    func setSupabaseSecrets() {
        do {
            try KeychainInterface.savePassword(
                password:  "https://xxx.supabase.co",
                account: "ringow.supabase.supabaseURL")
            try KeychainInterface.savePassword(
                password:  "sb_xxx",
                account: "ringow.supabase.supabaseKey")
            
            print("done Keychain")
        } catch {
            print(error)
        }
    }
}
