//
//  NSManagedObjectContext+Extensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/19/23.
//

import Foundation
import CoreData

extension NSManagedObjectContext{
    
    /// Returns the total amount of entities for a given entity.
    func totalObjects(entity:NSEntityDescription)-> Int{
        guard let name = entity.name else {
            return 0
        }
        
        let fr = NSFetchRequest<NSFetchRequestResult>(entityName: name)
        guard let tot = try? self.count(for: fr) else {
            return 0
        }
        return tot
    }
    
    /// Returns the total objects of a given entity
    var totalAuthors:Int{
        guard let total = try? self.count(for: Author.fetchRequest()) else {
            return 0
        }
        return total
    }
    
    var totalQuotes:Int {
        guard let total = try? self.count(for: Quote.fetchRequest()) else {
            return 0
        }
        return total
    }
    
    var totalThemes:Int {
        guard let total = try? self.count(for: Theme.fetchRequest()) else {
            return 0
        }
        return total
    }
    
    /// Only performs a save if there are changes to commit.
   /// - Returns: `true` if a save was needed. Otherwise, `false`.
   @discardableResult public func saveIfNeeded() throws -> Bool {
       guard hasChanges else { return false }
       try save()
       return true
   }
    
    
}




