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
        self.name ?? ""
    }
    
    /// nonnil with hashtag
    var unwrappedNameHashtag:String{
        return "#" + unwrappedName
    }
    
    /// Returns sanitized name.
    var unwrappedFuzzy:String{
        nameFuzzy ?? ""
    }
    
    ///Unique list of Themes
    var quoteList:[Quote]{
        let quoteSet =  quotes as? Set<Quote> ?? []
        return quoteSet.compactMap{$0}.uniqued().map{$0}
    }
    
    
    /// Initializer from a Struct
    convenience init(fromStruct:TagStruct, in context:NSManagedObjectContext) {
        self.init(context: context)
        self.name = fromStruct.name.trimmingCharacters(in: .whitespacesAndNewlines)
        self.nameFuzzy = (name ?? "").fuzzyString
    }
    
    //Returns the predicate that fetches all quotes with the given tag
    var quotePredicate:NSPredicate{
        NSPredicate(format: "ANY tags.name == %@", unwrappedName)
    }
    
    var tagStruct:TagStruct{
        TagStruct(name: unwrappedName)
    }
}

extension Tag:Unwrappable{
    var unwrappedPrincipal: String {
        unwrappedName
    }
}

extension Tag:Related {
    var total: Int {
        Int(self.totalQuotes)
    }
    
    var opposite: [String] {
        []
    }
    
    
}
