//
//  CoreDataManager.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import Foundation

protocol CoreDataManager {
    func insertBookmark(id: String)
    
    func removeBookmark(id: String)
    
    func getBookmarks() -> [String]
}
