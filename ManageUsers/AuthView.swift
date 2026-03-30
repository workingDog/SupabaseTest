//
//  AuthView.swift
//  ManageUsers
//
//  Created by Ringo Wathelet on 2026/03/23.
//
import Supabase
import SwiftUI


struct AuthView: View {
  @Environment(SupabaseManager.self) private var dbManager
    
  @State private var email = ""
  @State private var isLoading = false
  @State private var result: Result<Void, Error>?

  var body: some View {
    Form {
      Section {
        TextField("Email", text: $email)
          .textContentType(.emailAddress)
          .autocorrectionDisabled()
        #if os(iOS)
          .textInputAutocapitalization(.never)
        #endif
      }

      Section {
        Button("Sign in") {
          signInButtonTapped()
        }
        .buttonStyle(.borderedProminent)

        if isLoading {
          ProgressView()
        }
      }

      if let result {
        Section {
          switch result {
              case .success: Text("Check your inbox")
              case let .failure(error): Text(error.localizedDescription).foregroundStyle(.red)
          }
        }
      }
    }
    .onMac { $0.padding() }
    .onOpenURL(perform: { url in
      Task {
        do {
            try await dbManager.supabase.auth.session(from: url)
        } catch {
          result = .failure(error)
        }
      }
    })
  }

  func signInButtonTapped() {
    Task {
      isLoading = true
      defer { isLoading = false }

      do {
          
          try await dbManager.supabase.auth.signInWithOTP(email: email)
          
//          try await dbManager.supabase.auth.signInWithOTP(
//          email: email,
//          redirectTo: URL(string: "io.supabase.user-management://login-callback")
//        )
          
        result = .success(())
      } catch {
        result = .failure(error)
      }
    }
  }
}
