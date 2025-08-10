//
//  Resolver.swift
//  Gameskii
//
//  Created by Enrico Maricar on 06/01/25.
//

import Foundation
import Swinject

var globalResolver: Resolver?

class Resolver {
    private var container = Container.AppContainer
    
    func resolve<T>(_ type: T.Type) -> T {
        container.resolve(T.self)!
    }
}
