//
//  NSManagedObjectContext+Extensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/19/23.
//

import Foundation
import CoreData
import SwiftUI

//TODO: MOVE INTO ITS OWN Extensions

//extension Quote{
//    
//    /// Counts the total number of quotes
//    static func totalEntities(in moc:NSManagedObjectContext)->Int{
//        let fr = Quote.fetchRequest()
//        guard let total = try? moc.count(for: fr) else {
//            return 0
//        }
//        return total
//    }
//}

extension NSManagedObject{
    
    static func totalElements(in moc:NSManagedObjectContext, withPredicate:NSPredicate? = nil)->Int{
        let fr = Self.fetchRequest()
        fr.predicate = withPredicate
        let out = moc.performAndWait{
            guard let total = try? moc.count(for: fr) else {
                return 0
            }
            return total
        }
        return out
    }
    
    
}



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
//    var totalAuthors:Int{
//        guard let total = try? self.count(for: Author.fetchRequest()) else {
//            return 0
//        }
//        return total
//    }
    
//    var totalQuotes:Int {
//        guard let total = try? self.count(for: Quote.fetchRequest()) else {
//            return 0
//        }
//        return total
//    }
    
//    var totalThemes:Int {
//        guard let total = try? self.count(for: Theme.fetchRequest()) else {
//            return 0
//        }
//        return total
//    }
    
    /// totat quotes that are favorite
    var totalFavorites:Int {
        let fr = Quote.fetchRequest()
        fr.predicate = NSPredicate(format: "favorite == true")
        guard let total = try? self.count(for: fr) else {
            return 0
        }
        return total
    }
    
    /// counts the number of quotes with a given predicate
    ///  Number should be 0 or 1
    func countQuotes(_ predicate:NSPredicate)->Int{
        let fr = Quote.fetchRequest()
        fr.predicate = predicate
        guard let total = try? self.count(for: fr) else {
            return 0
        }
        return total
    }
    
    /// Counts the number of entities with a given name
    func count<T>(for: T.Type, withname name:String)->Int where T:NSManagedObject{
        let fr = T.fetchRequest()
        fr.predicate = NSPredicate(format: "name == %@", name)
        guard let total = try? self.count(for: fr) else {
            return 0
        }
        return total
    }
    
    /// Counts the number of entities with a given name without countint itself
    func count<T>(for: T.Type, withname name:String, except:NSManagedObject)->Int where T:NSManagedObject{
        
        guard let entityName = except.entity.name else { return 0}
        let fr = NSFetchRequest<NSFetchRequestResult>(entityName: entityName)
        fr.predicate = NSPredicate(format: "name == %@ AND SELF != %@", name, except)
        guard let total = try? self.count(for: fr) else {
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

// TODO: move elswhere
private struct CountMOC: EnvironmentKey {
    static let defaultValue: NSManagedObjectContext = NSManagedObjectContext(concurrencyType: .privateQueueConcurrencyType)
}

extension EnvironmentValues {
    var countMOC: NSManagedObjectContext {
        get { self[CountMOC.self] }
        set { self[CountMOC.self] = newValue }
    }
}


extension NSEntityDescription{
    
    var searchKey:String{
        if ["Tag", "Author", "Theme"].contains(self.name){
            return "name"
        }
        
        if self.name == "Quote"{
            return "quoteText"
        }
        
        return ""
    }
    
}





