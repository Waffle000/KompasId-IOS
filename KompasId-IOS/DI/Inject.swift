//
//  Inject.swift
//  Gameskii
//
//  Created by Enrico Maricar on 06/01/25.
//

import Foundation
import Swinject

@propertyWrapper
class Inject<T> {
    private var resolvedInstance: T?
    private var name: String?

    init(name: String? = nil) {
        guard let resolver = globalResolver else {
             fatalError("Global Resolver has not been set. Ensure that it is initialized at app launch.")
         }
        self.resolvedInstance = resolver.resolve(T.self)
        self.name = name
    }

    var wrappedValue: T {
        get {
            assert(resolvedInstance != nil, "Dependency not found: \(String(describing: T.self))")
            return resolvedInstance!
        }
        set {
            resolvedInstance = newValue
        }
    }
}

