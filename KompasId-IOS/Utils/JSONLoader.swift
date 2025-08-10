//
//  JSONLoader.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import SwiftUI

struct JSONLoader {
    static func load<T: Decodable>(_ filename: String, as type: T.Type = T.self) throws -> T {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            throw NSError(domain: "JSONLoader", code: 1, userInfo: [NSLocalizedDescriptionKey: "File \(filename).json not found in bundle"])
        }
        let data = try Data(contentsOf: url)
        let dec = JSONDecoder()
        return try dec.decode(T.self, from: data)
    }
}
