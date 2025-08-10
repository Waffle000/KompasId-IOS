//
//  CoreDataManagerImpl.swift
//  KompasId-IOS
//
//  Created by Enrico Maricar on 10/08/25.
//

import Foundation
import CoreData

class CoreDataManagerImpl: CoreDataManager {
    let container: NSPersistentContainer

    init() {
        container = NSPersistentContainer(name: "DataModel")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Unresolved error \(error)")
            }
        }
    }

    var context: NSManagedObjectContext {
        return container.viewContext
    }

    func saveContext() {
        let context = container.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }
    
    func insertBookmark(id: String) {
        let newBookmark = Bookmark(context: context)
        newBookmark.article_id = id
        
        saveContext()
    }
    
    func removeBookmark(id: String) {
        let request: NSFetchRequest<Bookmark> = Bookmark.fetchRequest()
        request.predicate = NSPredicate(format: "article_id == %@", id)

        do {
            let results = try context.fetch(request)
            for bookmark in results {
                context.delete(bookmark)
            }
            saveContext()
        } catch {
            print("Failed to remove bookmark for id \(id): \(error)")
        }
    }

    
    func getBookmarks() -> [String] {
        let request: NSFetchRequest<Bookmark> = Bookmark.fetchRequest()
        do {
            let historyList = try context.fetch(request)
            return historyList.compactMap { $0.article_id}
        } catch {
            print("Failed to fetch items: \(error)")
            return []
        }
    }
    
}
