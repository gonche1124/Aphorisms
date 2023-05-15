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
    
}

//from URL JSON to Structs


//From Structs to Core Data

//Read asset from the Assets file
