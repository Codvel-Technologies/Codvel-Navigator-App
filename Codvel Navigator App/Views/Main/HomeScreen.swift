//
//  HomeScreen.swift
//  Test UI Framework
//
//  Created by Veljko on 22. 1. 2026..
//

import Codvel_Navigator

/// Home Screen
struct HomeScreen: View {
    // MARK: - Properites
    @Environment(\.navigator) private var Navigator
    @Environment(AuthManager.self) private var authManager
    
    // MARK: - Content
    var body: some View { viewUI }
}

// MARK: - UI Elements
extension HomeScreen {
    // MARK: - View UI
    private var viewUI: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 40) {
                // Navigate to Screen 2
                Button {
                    navigate_screen2()
                } label: {
                    Text("Navigate to Screen 2")
                }
                
                // Logout to Guest state
                Button {
                    authManager.logout()
                } label: {
                    Text("Logout")
                }
                
                // Logout to Onboarding state
                Button {
                    authManager.backToOnboarding()
                } label: {
                    Text("Onboarding")
                }
            }
        }
    }
}

// MARK: - Navigation
extension HomeScreen {
    // MARK: -> Screen 2
    private func navigate_screen2() {
        Navigator(.push(Route.screen2.screen))
    }
}


// MARK: - Preview
/* -------------------------------------------------------------------------- */
#Preview {
    AppEntry()
        .environment(AuthManager())
        .environment(AppManager())
}
