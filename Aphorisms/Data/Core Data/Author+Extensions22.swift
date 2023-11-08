//
//  Author+Extensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/19/23.
//

import Foundation
import CoreData
import Algorithms

extension Author{
    
    ///Non nil name
    var unwrappedName:String{
        name ?? ""
    }
    
    var unwrappedFuzzy:String{
        nameFuzzy ?? ""
    }
    
    ///Unique list of Themes
    var themeList:[Theme]{
        let quoteSet =  quotes as? Set<Quote> ?? []
        return quoteSet.flatMap{$0.themesArray}.uniqued().map{$0}
        //return quoteSet.compactMap{$0.theme}.uniqued().map{$0}
    }
    
    /// Initializer from a Struct
    convenience init(fromStruct:AuthorStruct, in context:NSManagedObjectContext) {
        self.init(context: context)
        self.name = fromStruct.name.trimmingCharacters(in: .whitespacesAndNewlines)
        self.nameFuzzy = (name ?? "").fuzzyString
        
    }
    
    //Returns the predicate that fetches all quotes with the given Theme
    var quotePredicate:NSPredicate{
        NSPredicate(format: "author.name == %@", unwrappedName)
    }
    
    /// returns a struct
    var authorStruct:AuthorStruct{
        AuthorStruct(name: self.unwrappedName)
    }
}

extension Author:Unwrappable{
    var unwrappedPrincipal: String {
        unwrappedName
    }
}

//TODO: Move to framework
extension String{
    
    var fuzzyString:String{
        self.folding(options:  [.diacriticInsensitive, .widthInsensitive, .caseInsensitive], locale: .current).replacingOccurrences(of: "[^A-Za-z0-9]+", with: "",options: [.regularExpression])
    }
}
