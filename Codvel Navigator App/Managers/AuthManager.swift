//
//  AuthManager.swift
//  Codvel Navigator App
//
//  Created by Veljko Bažalac on 24. 2. 2026..
//

import SwiftUI

/// Manager in charge of Authentication
@Observable
class AuthManager {
    // MARK: - State
    var authState: AuthState = .loggedIn
}

// MARK: - Functions
extension AuthManager {
    // MARK: - Login
    func login() {
        withAnimation {
            authState = .loggedIn
        }
    }
    
    // MARK: - Logout
    func logout() {
        withAnimation {
            authState = .guest
        }
    }
    
    // MARK: - Onboarding
    func backToOnboarding() {
        withAnimation {
            authState = .onboarding
        }
    }
}
