//
//  Codvel_Navigator_AppApp.swift
//  Codvel Navigator App
//
//  Created by Veljko Bažalac on 24. 2. 2026..
//

import SwiftUI

@main
struct Codvel_Navigator_AppApp: App {
    // MARK: - Properties
    @State private var appManager = AppManager()
    @State private var authManager = AuthManager()
    
    // MARK: - Content
    var body: some Scene {
        WindowGroup {
            AppEntry()
                .environment(appManager)
                .environment(authManager)
        }
    }
}
