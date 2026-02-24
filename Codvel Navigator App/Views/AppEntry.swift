//
//  AppEntry.swift
//  Codvel Navigator App
//
//  Created by Veljko Bažalac on 24. 2. 2026..
//

import Codvel_Navigator

/// First View that is used when app is started
struct AppEntry: View {
    // MARK: - Properties
    @Environment(AuthManager.self) private var authManager
    @State private var onboardingPath: [NavigatorRoute] = []
    @State private var guestPath: [NavigatorRoute] = []
    @State private var mainPath: [NavigatorRoute] = []
    
    // MARK: - Content
    var body: some View {
        switch authManager.authState {
        case .onboarding:
            NavigatorStack(path: $onboardingPath,
                           pathType: NavigatorPathType.onboarding.type) {
                OnboardingScreen()
            }
            
        case .guest:
            NavigatorStack(path: $guestPath,
                           pathType: NavigatorPathType.guest.type) {
                GuestScreen()
            }
            
        case .loggedIn:
            NavigatorStack(path: $mainPath,
                           pathType: NavigatorPathType.main.type) {
                HomeScreen()
            }
        }
    }
}

/* -------------------------------------------------------------------------- */
// MARK: - Preview
#Preview {
    AppEntry()
        .environment(AuthManager())
}
