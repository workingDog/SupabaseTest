//
//  ProfileView.swift
//  ManageUsers
//
//  Created by Ringo Wathelet on 2026/03/23.
//
import PhotosUI
import Supabase
import SwiftUI


struct ProfileView: View {
  @Environment(SupabaseManager.self) private var dbManager
    
  @State private var username = ""
  @State private var fullName = ""
  @State private var website = ""

  @State private var isLoading = false

  @State private var imageSelection: PhotosPickerItem?
  @State private var avatarImage: AvatarImage?

  var body: some View {
    NavigationStack {
      Form {
        Section {
          HStack {
            Group {
              if let avatarImage {
                avatarImage.image.resizable()
              } else {
                Color.clear
              }
            }
            .scaledToFit()
            .frame(width: 80, height: 80)

            Spacer()

            PhotosPicker(selection: $imageSelection, matching: .images) {
              Image(systemName: "photo.circle")
                .symbolRenderingMode(.multicolor)
                .font(.system(size: 40))
                .foregroundColor(.accentColor)
            }
          }
        }

          Section {
              TextField("Username: ", text: $username)
                  .textContentType(.username)
#if os(iOS)
                  .textInputAutocapitalization(.never)
#endif
              
              TextField("Full name: ", text: $fullName)
                  .textContentType(.name)
#if os(iOS)
                  .textInputAutocapitalization(.never)
#endif
              
              TextField("Website: ", text: $website)
                  .textContentType(.URL)
#if os(iOS)
                  .textInputAutocapitalization(.never)
#endif
          }

        Section {
          Button("Update profile") {
            updateProfileButtonTapped()
          }
          .buttonStyle(.borderedProminent)

          if isLoading {
            ProgressView()
          }
        }
      }
      .onMac { $0.padding() }
      .navigationTitle("Profile")
      .toolbar {
          ToolbarItem {
              Button("Sign out", role: .destructive) {
                  Task {
                      await dbManager.signOut()
                  }
              }
              .buttonStyle(.borderedProminent)
          }
      }
      .onChange(of: imageSelection) { _, newValue in
        guard let newValue else { return }
        loadTransferable(from: newValue)
      }
    }
    .task {
      await getInitialProfile()
    }
  }

  func getInitialProfile() async {
    do {
        let currentUser = try await dbManager.supabase.auth.session.user

        let profile: Profile = try await dbManager.supabase
        .from("profiles")
        .select()
        .eq("id", value: currentUser.id)
        .single()
        .execute()
        .value

      username = profile.username ?? ""
      fullName = profile.fullName ?? ""
      website = profile.website ?? ""

      if let avatarURL = profile.avatarURL, !avatarURL.isEmpty {
        try await downloadImage(path: avatarURL)
      }

    } catch {
      debugPrint(error)
    }
  }

  func updateProfileButtonTapped() {
    Task {
      isLoading = true
      defer { isLoading = false }
      do {
        let imageURL = try await uploadImage()

          let currentUser = try await dbManager.supabase.auth.session.user

        let updatedProfile = Profile(
          username: username,
          fullName: fullName,
          website: website,
          avatarURL: imageURL
        )

          try await dbManager.supabase
          .from("profiles")
          .update(updatedProfile)
          .eq("id", value: currentUser.id)
          .execute()
      } catch {
        debugPrint(error)
      }
    }
  }

  private func loadTransferable(from imageSelection: PhotosPickerItem) {
    Task {
      do {
        avatarImage = try await imageSelection.loadTransferable(type: AvatarImage.self)
      } catch {
        debugPrint(error)
      }
    }
  }

  private func downloadImage(path: String) async throws {
      let data = try await dbManager.supabase.storage.from("avatars").download(path: path)
    avatarImage = AvatarImage(data: data)
  }

  private func uploadImage() async throws -> String? {
    guard let data = avatarImage?.data else { return nil }

    let filePath = "\(UUID().uuidString).jpeg"

      try await dbManager.supabase.storage
      .from("avatars")
      .upload(
        filePath,
        data: data,
        options: FileOptions(contentType: "image/jpeg")
      )

    return filePath
  }
}
