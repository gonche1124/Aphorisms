//
//  CoreDataExtensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/13/23.
//

import Foundation
import CoreData
//import Algorithms

///MOve to Swift file with extensions
///Algorithms package uses custom types that are hard to use with
extension Sequence where Element: Hashable {
    func uniqued() -> [Element] {
        var set = Set<Element>()
        return filter { set.insert($0).inserted }
    }
}


////MARK: Custom Protocols
//protocol Unwrappable{
//
//    /// main value to display unwrapped
//    var unwrappedValue:String{ get }
//}

extension NSManagedObjectContext{
    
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
    
}
