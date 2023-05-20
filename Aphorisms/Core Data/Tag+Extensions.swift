//
//  Tag+Extensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/19/23.
//

import Foundation
import CoreData
import Algorithms

extension Tag{
    
    ///Non nil name
    var unwrappedName:String{
        name ?? ""
    }
    
    ///Remove de diacritics
    var unwrappedSearchName:String{
        unwrappedName.folding(options:  [.diacriticInsensitive, .widthInsensitive, .caseInsensitive], locale: .current)
    }
    
    ///Unique list of Themes
    var quoteList:[Quote]{
        let quoteSet =  quotes as? Set<Quote> ?? []
        return quoteSet.compactMap{$0}.uniqued().map{$0}
    }
    
    
    /// Initializer from a Struct
    convenience init(fromStruct:TagStruct, in context:NSManagedObjectContext) {
        self.init(context: context)
        self.name = fromStruct.name
    }
    
    //Returns the predicate that fetches all quotes with the given tag
    var quotePredicate:NSPredicate{
        NSPredicate(format: "ANY hasTags.tagName == %@", unwrappedName)
    }
    
    var tagStruct:TagStruct{
        TagStruct(name: unwrappedName)
    }
}
