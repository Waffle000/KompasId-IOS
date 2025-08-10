//
//  AppContainer.swift
//  Gameskii
//
//  Created by Enrico Maricar on 06/01/25.
//

import Foundation
import Swinject

extension Container {
    static var AppContainer : Container {
        let container = Container()
        
        container.register(CoreDataManager.self) { _ in
            CoreDataManagerImpl()
        }
        
        return container
    }
}

