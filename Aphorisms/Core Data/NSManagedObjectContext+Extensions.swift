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
    
    
}

extension Author{
    
    static var countRequest:NSFetchRequest<NSFetchRequestResult> {
        let fr = NSFetchRequest<NSFetchRequestResult>(entityName: "Author")
            fr.resultType = .countResultType
            return fr
    }
}

//extension NSFetchRequest {
//
//    static func countAuthorsFetchRequest()->NSFetchRequest {
//        let fr = NSFetchRequest(entityName: "Author")
//        fr.resultType = .countResultType
//        return fr
//    }
//
//}

