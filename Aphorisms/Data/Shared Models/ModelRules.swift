//
//  ModelRules.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/1/23.
//

import Foundation
import CoreData
import Swift
import OSLog



class DataCleanupModel:ObservableObject{
    
    let bgMOC = PersistenceController.shared.container.newBackgroundContext()
    
    //Author Rules
    @Published var authorRules:[RegexRule] = 
            [RegexRule(title: "Starts with Dash", pattern: #"^-"#, description: "Removes dashes at the start of the name"),
             RegexRule(title: "Starts with doule quotes", pattern: #"^""#, description: "Removes double quotes at the start of the name"),
             RegexRule(title: "Ends with doule quotes", pattern: #""$"#, description: "Removes double quotes at the end of the name"),
             RegexRule(title: "Parenthesis at beginning ", pattern: #"^\(.*\)[\, ]*"#, description: "Removes words inside parenthesis at start of name"),
             RegexRule(title: "Biblical Verses", pattern: #" [\d]{1,2}: ?[\d]{1,2}-?[\d]*"#, description: "Removes the trailing verses of biblica references")]
    
    //Theme Rules
    @Published var themeRules:[SplitRule] =
             [SplitRule(title: "Multiple Themes", splitWord: " and ", description: "Splits themes that are combined by the AND connector")]
    
    /// generic fuvtion to substitute a match in a string with ""
    func applyRegex<T>(_ regex:Regex<AnyRegexOutput>, for managedObjectType:T.Type,updating:WritableKeyPath<T, String?>, in moc:NSManagedObjectContext) -> Int
    where T:NSManagedObject{
        
        guard let entityName = T.entity().name else {
            print("no entity name")
            return 0
        }
        let request = NSFetchRequest<T>(entityName: entityName)
        request.predicate = NSPredicate(value:true)
        
        //check for values.... unnecesary??
        guard let entities = try? moc.fetch(request), !entities.isEmpty else {
            print ("No match")
            return 0
        }
        
        //update values
        var counter = 0
        for var item in entities {
            if let name = item[keyPath: updating], name.contains(regex){
                let newName = name.replacing(regex, with: "")
                item[keyPath: updating] = newName
                counter = counter + 1
                Logger.ruleLogger.info("\(name)-->\(newName)")
            }
        }
        return counter
    }
    
    /// Splits the element by the separator and adds it to the quote.
    func splitElements<T>(by splitString:String, for managedObjectType:T.Type, updating:WritableKeyPath<T, String?>, in moc:NSManagedObjectContext) -> Int where T:NSManagedObject{
        
        guard let entityName = T.entity().name else {
            print("no entity name")
            return 0
        }
        let request = NSFetchRequest<T>(entityName: entityName)
        request.predicate = NSPredicate(value:true)
        
        //check for values.... unnecesary??
        guard let entities = try? moc.fetch(request), !entities.isEmpty else {
            print ("No match")
            return 0
        }
        
        //Iterate over entities and split them up
        var counter = 0
        for var entity in entities{
            if let name = entity[keyPath: updating], name.lowercased().contains(splitString){
                let components = name.lowercased().components(separatedBy: splitString)
                for (n, newName)  in components.enumerated() {
                    if n == 0 {
                        entity[keyPath: updating] = newName
                    }else{
                        //CReate new entity and add the relatiionships.
                        let newEntity = managedObjectType.init(context: moc)
                        newEntity.setValue(newName, forKey: "name")
                        newEntity.setValue(newName.fuzzyString, forKey: "nameFuzzy")
                        //set quotes that were associated to the original Entity.
                        if let quoteArray = entity.value(forKey: "quotes") as? [Quote]{
                            newEntity.setValue(quoteArray, forKey: "quotes")
                        }
                        
                        
                    }
                }
            }
        }
        
        return counter
    }
    
    //MARK: -
    
    func processRules(){
        Task{
            //creates imprter for merging
            let importer = Importer(context: bgMOC)
            
            // process Author rules
            let rulesToApply = authorRules.filter{$0.isActive == true}
            for item in rulesToApply{
                Logger.ruleLogger.info("==Applying \(item.title) to author with regex: \(item.pattern)")
                if let regexPattern = try? Regex(item.pattern) {
                    let tot = self.applyRegex(regexPattern, for: Author.self, updating: \.name, in: bgMOC)
                    Logger.ruleLogger.info("==Changed: \(tot)")
                }
            }
            
            try? bgMOC.saveIfNeeded()
            await importer.mergeDuplicates([.authors], in: bgMOC)
            try? bgMOC.saveIfNeeded()
        }
    }
    
    
    
}
