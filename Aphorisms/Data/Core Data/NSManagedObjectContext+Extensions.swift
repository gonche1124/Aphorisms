////
////  NSManagedObjectContext+Extensions.swift
////  Aphorisms
////
////  Created by Andres Gonzalez Casabianca on 5/19/23.
////
//
//import Foundation
//import SwiftUI
//
//extension NSManagedObject{
//    
//    static func totalElements(in moc:NSManagedObjectContext, withPredicate:NSPredicate? = nil)->Int{
//        let fr = Self.fetchRequest()
//        fr.predicate = withPredicate
//        do{
//            let count = try moc.count(for: fr)
//            return count
//        }
//        catch{
//            return 0
//        }
//    }
//    
//    /// Shows a string that represents the elements in the array out of the total
//    ///
//    static func countOfTotal(in moc:NSManagedObjectContext, entityList:any Collection, preFiltered:NSPredicate? = nil)->String{
//        let total =  Self.totalElements(in: moc, withPredicate: preFiltered)  //moc.totalAuthors
//        let totalString = total.formatted(.number)
//        if total == entityList.count {
//            return "Showing all \(totalString)"
//        }else{
//            return "Showing \(entityList.count.formatted(.number)) out of \(totalString)"
//        }
//    }
//    
//    /// Displays a localized name of the entity.
//    static var title:String{
//        switch Self.entity().name! {
//        case "Tag":
//            String(localized: "Tag.Title", comment: "Static entity title")
//        case "Theme":
//            String(localized: "Theme.Title",comment: "Static entity title")
//        case "Author":
//            String(localized: "Author.Title", comment: "Static entity title")
//        case "Quote":
//            String(localized: "Quote.Title", comment: "Static entity title")
//        default:
//            "TBD"
//        }
//    }
//}
//
//
//
//extension NSManagedObjectContext{
//    
//    /// Counts the number of entities with a given name without countint itself
//    func count<T>(for: T.Type, withname name:String, except:NSManagedObject)->Int where T:NSManagedObject{
//        
//        guard let entityName = except.entity.name else { return 0}
//        let fr = NSFetchRequest<NSFetchRequestResult>(entityName: entityName)
//        fr.predicate = NSPredicate(format: "name == %@ AND SELF != %@", name, except)
//        guard let total = try? self.count(for: fr) else {
//            return 0
//        }
//        return total
//    }
//    
//    
//    /// Only performs a save if there are changes to commit.
//   /// - Returns: `true` if a save was needed. Otherwise, `false`.
//   @discardableResult public func saveIfNeeded() throws -> Bool {
//       guard hasChanges else { return false }
//       try save()
//       return true
//   }
//    
//}
//
//// TODO: move elswhere
//private struct CountMOC: EnvironmentKey {
//    static let defaultValue: NSManagedObjectContext = NSManagedObjectContext(concurrencyType: .privateQueueConcurrencyType)
//}
//
//extension EnvironmentValues {
//    var countMOC: NSManagedObjectContext {
//        get { self[CountMOC.self] }
//        set { self[CountMOC.self] = newValue }
//    }
//}
//
//
//extension NSEntityDescription{
//    
//    var searchKey:String{
//        if ["Tag", "Author", "Theme"].contains(self.name){
//            return "name"
//        }
//        
//        if self.name == "Quote"{
//            return "quoteText"
//        }
//        
//        return ""
//    }
//    
//}
//
//
//
//
//
