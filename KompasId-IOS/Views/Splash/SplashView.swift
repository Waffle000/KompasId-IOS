//
//  SplashView.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 08/08/25.
//

import Foundation
import SwiftUI

struct SplashView : View {
    
    @EnvironmentObject var router : Router
    
    @State var showLogo : Bool = false
    
    var body: some View {
        ZStack {
            
            if showLogo{
                Image("KompasLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 160, height: 160)
                    .transition(.opacity)
            }
            
        }
        .animation(.easeInOut(duration: 0.5), value: showLogo)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                showLogo = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                showLogo = false
                router.clearAllAndNavigate(to: .home)
            }
        }
    }
}
