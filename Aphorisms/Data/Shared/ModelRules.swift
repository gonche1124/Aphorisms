//
//  ModelRules.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/1/23.
//

import Foundation
import CoreData

struct Rule{
    var name:String
    var regexRule:Regex<Any>
    var description:String
}


struct RulesModel{
    
    let bgMOC = PersistenceController.shared.container.newBackgroundContext()
    
    
    func startWith(_ initialCharacter:String, saving:Bool = true, moc:NSManagedObjectContext? = nil){
        
        //Fetch Request
        let authorFRQ = Author.fetchRequest()
        authorFRQ.predicate = NSPredicate(format:"name BEGINSWITH [cd] %@", initialCharacter)
        
        //define moc
        let lmoc =  moc ?? self.bgMOC
        
        guard let authors = try? lmoc.fetch(authorFRQ), !authors.isEmpty else {
            return
        }
        //update values
        for item in authors {
            if let name = item.name {
                item.name = String(name.dropFirst())
            }
        }
        
        // conditionally save
        if saving {
            try? lmoc.save()
        }
    }
    
    func hasParenthesis(saving:Bool = true, moc:NSManagedObjectContext? = nil){
        
        //define moc
        let lmoc =  moc ?? self.bgMOC
        
        //Define refex
        let regexTry = try? Regex(#"\(.*\)"#)
        guard let regex = regexTry else {
            return print("wrong regex")
        }
        
        //Fetch Request
        let authorFRQ = Author.fetchRequest()
        authorFRQ.predicate = NSPredicate(value:true)
        //NSPredicate(format:"name MATCHES [cd] %@", #"*\(*\)*"#)
        //NSPredicate(format:"name MATCHES [cd] %@", "*(*)*")
        
        
        
        guard let authors = try? lmoc.fetch(authorFRQ), !authors.isEmpty else {
            return print ("No match")
        }
        //update values
        for item in authors {
            if let name = item.name {
                let fullName = name.replacing(regex, with: "")
                item.name = fullName
            }
        }
        
        // conditionally save
        if saving {
            try? lmoc.save()
        }
    }
    
    /// generic fuvtion
    func applyRegex<T>(_ regex:Regex<AnyRegexOutput>,
                    for managedObjectType:T.Type,
                    updating:WritableKeyPath<T, String?>, in
                    moc:NSManagedObjectContext) where T:NSManagedObject{
        
        guard let entityName = T.entity().name else {
            return print("no entity name")
        }
        let request = NSFetchRequest<T>(entityName: entityName)
        request.predicate = NSPredicate(value:true)
        
        //check for values.... unnecesary??
        guard let entities = try? moc.fetch(request), !entities.isEmpty else {
            return print ("No match")
        }
        
        //update values
        for var item in entities {
            if var name = item[keyPath: updating] {
                let newName = name.replacing(regex, with: "")
                item[keyPath: updating] = newName
            }
        }
    }
    
    
    
}
