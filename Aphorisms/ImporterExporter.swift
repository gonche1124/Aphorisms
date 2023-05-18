//
//  ImporterExporter.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/13/23.
//

import Foundation
import CoreData
import Algorithms
import AppKit


//TODO: Implement

struct Importer{
    
    var url:String = ""
    
    /// Load a dta asset from the catalog withg a given string
    func decodeLocalQuotes(_ file:String)->[QuoteStruct]{
        
        guard let asset = NSDataAsset(name: file) else {
            fatalError("Missing data asset: \(file)")
        }
        
        //Setups the decoder
        let decoder = JSONDecoder()
        guard let loaded = try? decoder.decode([QuoteStruct].self, from: asset.data) else {
            fatalError("Failed to decode \(file) from bundle.")
        }
        
        print("Imported \(file) with \(loaded.count) quotes")
        return loaded
    }
    
    
    /// Duplicate GENERICS based as long as NSMAnagedObetc conforms to unwrappable
//    func duplicateEntities<T>(context:NSManagedObjectContext)->[T] where T:NSManagedObject, T:Unwrappable {
//        guard let entityName = T.entity().name else {
//            return []
//        }
//        let request = NSFetchRequest<T>(entityName: entityName)
//        guard let  results = try? context.fetch(request) else {
//            return []
//        }
//
//        let grouppedArray = Dictionary(results.map{($0.unwrappedValue, 1)}, uniquingKeysWith: +)
//        let duplicateValues = grouppedArray.filter{$1 > 1}.keys
//        let output = results.filter{ entity in
//            duplicateValues.contains(entity.unwrappedValue)
//        }
//        return output
//    }
    
    func duplicateEntities<T>(for: T.Type, keypath:KeyPath<T, String>, context:NSManagedObjectContext)->[String] where T:NSManagedObject {
        //Check that the entity name is not empty
        guard let entityName = T.entity().name else {
            return []
        }
        //Check that the results of the fetch request is not empty
        let request = NSFetchRequest<T>(entityName: entityName)
        guard let  results = try? context.fetch(request) else {
            return []
        }
        
        // Filters the list for duplicates
        let grouppedArray = Dictionary(results.map{($0[keyPath: keypath], 1)}, uniquingKeysWith: +)
        let duplicateValues = grouppedArray.filter{$1 > 1}.keys
        return Array(duplicateValues)
        
//        let output = results.filter{ entity in
//            //print("===" + entity[keyPath: keypath] + "\(duplicateValues.contains(entity[keyPath: keypath]))")
//            return duplicateValues.contains(entity[keyPath: keypath])
//        }
//        return output
    }
    
    //Merge N Authors
    
    //Merge N Themes
    
    //Merge N Tags
    
    

    
}





//from URL JSON to Structs


//From Structs to Core Data

//Read asset from the Assets file
