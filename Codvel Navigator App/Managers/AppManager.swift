//
//  AppManager.swift
//  Codvel Navigator App
//
//  Created by Veljko Bažalac on 24. 2. 2026..
//

import Codvel_Navigator

@Observable
class AppManager {
    // MARK: - Properties
    private let navigatorManager = NavigatorManager.shared
    
    // MARK: - Init
    init() {
        // Navigator
        navigatorManager.setup_defaultPath(NavigatorPathType.main.type)
    }
}
