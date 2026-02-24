//
//  OnboardingScreen.swift
//  Codvel Navigator App
//
//  Created by Veljko Bažalac on 24. 2. 2026..
//

import SwiftUI

/// Screen that is used for Onboarding Auth State
struct OnboardingScreen: View {
    // MARK: - Properties
    @Environment(AuthManager.self) private var authManager
    
    // MARK: - Content
    var body: some View { viewUI }
}

// MARK: - UI Elements
extension OnboardingScreen {
    // MARK: - View UI
    private var viewUI: some View {
        ZStack {
            Color.yellow.ignoresSafeArea()
            
            // Go to Guest State
            Button {
                authManager.logout()
            } label: {
                Text("Finish onboarding")
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

/* -------------------------------------------------------------------------- */
// MARK: - Preview
#Preview {
    AppEntry()
        .environment(AuthManager())
        .environment(AppManager())
}
