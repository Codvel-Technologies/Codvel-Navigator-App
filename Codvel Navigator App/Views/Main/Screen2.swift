//
//  Screen2.swift
//  Tcom iOS App
//
//  Created by Veljko on 4.9.24..
//

import Codvel_Navigator

struct Screen2: View {
    @Environment(\.navigator) private var Navigator
    
    var body: some View {
        Button(action: {
            navigate_screen3()
        }, label: {
            Text("Push to Screen 3")
        })
    }
}

// MARK: - Navigation
extension Screen2 {
    // MARK: -> Screen
    private func navigate_screen3() {
        Navigator(.push(Route.screen3(profileID: 1).screen))
    }
}

#Preview {
    Screen2()
}
