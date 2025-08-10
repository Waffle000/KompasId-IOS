//
//  Router.swift
//  Gameskii
//
//  Created by Ayatullah Ma'arif on 13/01/25.
//

import SwiftUI

final class Router : ObservableObject{
    
    @Published var navPath : [Destination] = []

    func navigate(to destination: Destination) {
        navPath.append(destination)
    }
    
    func navigateBack() {
        navPath.removeLast()
    }
    
    func navigateBack(count: Int){
        if count > navPath.count {
            self.navigateToRoot()
        } else {
            navPath.removeLast(count)
        }
    }
    
    func navigateToRoot() {
        navPath.removeLast(navPath.count)
    }
    
    func clearAllAndNavigate(to destination: Destination) {
        navPath.append(destination)

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if let last = self.navPath.last {
                self.navPath = [last]
            }
        }
    }

  func navigateBack(to destination: Destination, fallBack: (() -> Void)?) {
    if let index = navPath.lastIndex(of: destination) {
      let countToRemove = navPath.count - index - 1
      navigateBack(count: countToRemove)
    } else {
      fallBack?()
    }
  }
}
