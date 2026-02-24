//
//  Screen3.swift
//  Tcom iOS App
//
//  Created by Veljko on 4.9.24..
//

import Codvel_Navigator

struct Screen3: View {
    @Environment(\.navigator) private var Navigator
    let profileID: Int
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Profile: \(profileID)")
            
            Button(action: {
                Navigator(.push(Route.screen3(profileID: profileID + 1).screen))
            },
                   label: {
                Text("Push")
            })
            
            
            Button(action: {
                Navigator(.popTo(Route.screen3(profileID: 2).screen))
            },
                   label: {
                Text("Pop to Profile ID 2")
            })
            
            Button(action: {
                Navigator(.popToRoot())
            },
                   label: {
                Text("Pop to Root")
            })
            
            Button(action: {
                Navigator(.pop(count: 3))
            },
                   label: {
                Text("Pop 3 screens")
            })
        }
    }
}

#Preview {
    Screen3(profileID: 1)
}
