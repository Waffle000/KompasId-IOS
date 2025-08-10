//
//  KompasId_IOSApp.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 07/08/25.
//

import SwiftUI

@main
struct KompasId_IOSApp: App {
    
    @StateObject var router: Router = Router()
    
    @StateObject var homeViewModel : HomeViewModel = HomeViewModel()
    
    @StateObject var detailViewmodel : DetailViewModel = DetailViewModel()
    
    @StateObject var bookmarkViewModel : BookMarkViewModel = BookMarkViewModel()
    
    init() {
        globalResolver = Resolver()
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.navPath) {
                SplashView()
                    .navigationDestination(for: Destination.self) { destination in
                        destination
                            .navigationBarBackButtonHidden()
                            .background{
                                if destination != .home {
                                    NavigationControllerHelper()
                                } else {
                                    DisableSwipeBackHelper()
                                }
                            }
                    }
                    .onOpenURL { url in
                        guard url.scheme?.lowercased() == "kompasid-ios" else { return }
                        let comps = url.pathComponents
                        if url.host?.lowercased() == "article", comps.count >= 2 {
                            let articleId = comps[1]
                            router.clearAllAndNavigate(to: .detail(articleId: articleId))
                        }
                    }
            }
            .environmentObject(router)
            .environmentObject(homeViewModel)
            .environmentObject(detailViewmodel)
            .environmentObject(bookmarkViewModel)
        }
        
    }
}
