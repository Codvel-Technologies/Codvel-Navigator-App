//
//  GuestScreen.swift
//  Codvel Navigator App
//
//  Created by Veljko Bažalac on 24. 2. 2026..
//

import SwiftUI

/// Screen that is used for Guest Auth State
struct GuestScreen: View {
    // MARK: - Properties
    @Environment(AuthManager.self) private var authManager
    
    // MARK: - Content
    var body: some View { viewUI }
}

// MARK: - UI Elements
extension GuestScreen {
    // MARK: - View UI
    private var viewUI: some View {
        ZStack {
            Color.orange.ignoresSafeArea()
            
            // Login
            Button {
                authManager.login()
            } label: {
                Text("Login")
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
