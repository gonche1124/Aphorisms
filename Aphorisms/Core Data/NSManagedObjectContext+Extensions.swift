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
    
}

