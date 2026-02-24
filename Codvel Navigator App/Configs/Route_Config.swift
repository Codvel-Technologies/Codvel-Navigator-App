//
//  Route_Config.swift
//  Tcom iOS App
//
//  Created by Veljko on 4.9.24..
//

import Codvel_Navigator

/// Enum for different Navigation Routes
enum Route {
    case screen2
    case screen3(profileID: Int)
}

// MARK: - Screens
extension Route {
    var screen: NavigatorRoute {
        switch self {
            // MARK: - Onboarding
        case .screen2:
            return NavigatorRoute(id: "screen_2", screen: Screen2())
            
        case .screen3(let profileID):
            return NavigatorRoute(id: "screen_3_\(profileID)",
                                  screen: Screen3(profileID: profileID))
        }
    }
}
