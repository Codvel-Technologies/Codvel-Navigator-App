//
//  Path_Config.swift
//  Tcom iOS App
//
//  Created by Veljko on 4.9.24..
//

import Codvel_Navigator

// MARK: - Navigator Path Types
enum NavigatorPathType {
    case onboarding
    case guest
    case main
    
    /// Navigator Path object from Tcom Navigator
    var type: NavigatorPath {
        switch self {
        case .onboarding:                       return NavigatorPath(id: 1)
        case .guest:                            return NavigatorPath(id: 2)
        case .main:                             return NavigatorPath(id: 3)
        }
    }
}
