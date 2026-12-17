    //
    //  ProfileView.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 13/11/2026.
    //

import SwiftUI
import PhotosUI


struct ProfileView: View {
    
    @State private var firstName    : String    = "Adham"
    @State private var lastName     : String    = "Raouf"
    @State private var companyName  : String    = "IOS Developer."
    @State private var bio          : String    = ""
    @State private var avatar       : UIImage   = PlaceholderImage.avatar
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var isPickerPresented = false
    @State private var isPreviewPresented = false
    @Namespace private var avatarNamespace
    @FocusState private var focusedField: ProfileField?
    @State private var alertItem: AlertItem?
    
    var body: some View {
        VStack(spacing: 15) {
            ZStack {
    
                NameBackgroundView()
    
                HStack {
                    ZStack {
                        if isPreviewPresented {
                                // Keeps the layout stable while the avatar "leaves" its spot
                            Color.clear
                                .frame(width: 84, height: 84)
                                .padding(.leading, 12)
                        } else {
                            AvatarView(width: 84, height: 84, image: avatar)
                                .matchedGeometryEffect(id: "avatar", in: avatarNamespace)
                                .padding(.leading, 12)
                        }
                        
                        EditImageView()
                            .opacity(isPreviewPresented ? 0 : 1)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        isPickerPresented = true
                    }
                    .onLongPressGesture(minimumDuration: 0.3) {
                        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                            isPreviewPresented = true
                        }
                    }
                    .accessibilityLabel("Profile photo")
                    .accessibilityHint("tap to change the photo. tap and hold to preview.")
                    .accessibilityAddTraits(.isButton)
                 
                    VStack(alignment: .leading) {
                        
                        TextField("Frist Name", text: $firstName)
                            .ProfileNameStyle()
                            .focused($focusedField, equals: .firstName)
                        
                        TextField("Last Name", text: $lastName)
                            .ProfileNameStyle()
                            .focused($focusedField, equals: .lastName)
                        
                        TextField("Company Name", text: $companyName)
                            .lineLimit(2)
                            .minimumScaleFactor(0.75)
                            .focused($focusedField, equals: .company)
          
                    }
                    .padding(.leading)
                    .padding(.trailing, 16)
                }
                .padding()
            }
            
            
            BioHeaderView(bio: $bio)
            
            
            TextEditor(text: $bio)
                .focused($focusedField, equals: .bio)
                .frame(height: 100)
                .overlay(RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.secondary, lineWidth: 1.5))
                .padding(.horizontal, 20)
            
            Spacer()
            
            Button {
                createProfile()
            } label: {
                DDGButton(title: "Create Profile")
                
            }
            .padding(.bottom)
            
        }
        .centeredAlert(item: $alertItem)
        .contentShape(Rectangle())
        .onTapGesture { focusedField = nil }
        .padding(.top, 5)
        .navigationTitle("Profile")
        .photosPicker(isPresented: $isPickerPresented,
                      selection: $selectedPhoto,
                      matching: .images)
        .overlay {
            ZStack {
                if isPreviewPresented {
                    Color.black.opacity(0.5)
                        .ignoresSafeArea()
                        .onTapGesture { dismissPreview() }
                        .transition(.opacity)
                    
                    AvatarPreviewView(image: avatar,
                                      namespace: avatarNamespace) { dismissPreview() }
                }
            }
        }

        .task(id: selectedPhoto) {
            await loadPhoto()
        }
        
        
    }
    
    
    
    
    
    private func isValidProfile() -> Bool {
        guard !firstName.isEmpty,
              !lastName.isEmpty,
              !companyName.isEmpty,
              !bio.isEmpty,
              avatar != PlaceholderImage.avatar,
              bio.count <= 100 else { return false }
        
        return true
    }

    
    func createProfile() {
        guard isValidProfile() else {
            alertItem = AlertContext.invalidProfile
            focusedField = nil
            return
        }
        focusedField = nil
    }
    
    
    
    
    private func dismissPreview() {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
            isPreviewPresented = false
        }
    }
    
    
    private func loadPhoto() async {
        guard let selectedPhoto else { return }
        do {
            if let data = try await selectedPhoto.loadTransferable(type: Data.self),
               let uiImage = UIImage(data: data) {
                avatar = uiImage
            }
        } catch {
            print("📷 Failed to load photo:", error)
        }
    }
}

#Preview {
    NavigationStack {
        ProfileView()
    }
}




struct AvatarPreviewView: View {
    let image: UIImage
    let namespace: Namespace.ID
    let onClose: () -> Void
    
    var body: some View {
        Image(uiImage: image)
            .resizable()
            .scaledToFit()
            .frame(maxWidth: 320, maxHeight: 420)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .matchedGeometryEffect(id: "avatar", in: namespace)
            .overlay(alignment: .topTrailing) {
                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(.white, .black.opacity(0.5))
                        .padding(10)
                }
            }
            .shadow(color: .black.opacity(0.3), radius: 20, y: 10)
            .padding(.horizontal, 24)
            .onTapGesture { onClose() }
    }
}




struct NameBackgroundView: View {
    var body: some View {
        Color(.secondarySystemBackground)
            .frame(height: 140)
            .clipShape(.rect(cornerRadius: 15))
            .padding(.horizontal)
    }
}






struct EditImageView: View {
    var body: some View {
        Image(systemName: "square.and.pencil")
            .resizable()
            .scaledToFit()
            .frame(width: 15, height: 15)
            .foregroundStyle(.white)
            .offset(x:7, y: 30)
    }
}



struct BioHeaderView: View {
    @Binding var bio: String
    var body: some View {
        HStack {
            Text("Bio:")
                .font(.callout)
                .foregroundStyle(.secondary)
            
            Text("\(100 - bio.count)")
                .bold()
                .font(.callout)
                .foregroundStyle(bio.count > 100 ? .brandSecondary : .brandPrimary )
            
            Text("characters remain")
                .font(.callout)
                .foregroundStyle(.secondary)
            
            Spacer()
            Button {
                
            } label: {
                Label("Check Out", systemImage: "mappin.and.ellipse")
                    .padding(.horizontal,8)
                    .padding(.vertical, 5)
                    .background(.brandSecondary)
                    .clipShape(.rect(cornerRadius: 8))
                    .foregroundStyle(.white)
            }
        }
        .padding(.horizontal)
    }
}


enum ProfileField: Hashable {
    case firstName, lastName, company, bio
}
