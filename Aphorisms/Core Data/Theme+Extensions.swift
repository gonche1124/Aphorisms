//
//  Theme+Extensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/19/23.
//

import Foundation
import CoreData
import Algorithms

extension Theme{
   
    ///Non nil name
    var unwrappedName:String{
        name ?? ""
    }
    
    /// Remove de diacritics
    var unwrappedSearchName:String{
        unwrappedName.folding(options:  [.diacriticInsensitive, .widthInsensitive, .caseInsensitive], locale: .current)
    }
    
    ///Unique list of Themes
    var authorList:[Author]{
        let quoteSet =  quotes as? Set<Quote> ?? []
        return quoteSet.compactMap{$0.author}.uniqued().map{$0}
    }
    
    /// Initializer from a Struct
    convenience init(fromStruct:ThemeStruct, in context:NSManagedObjectContext) {
        self.init(context: context)
        self.name = fromStruct.name
    }
    
    //Returns the predicate that fetches all quotes with the given Theme
    var quotePredicate:NSPredicate{
        NSPredicate(format: "theme.name == %@", unwrappedName)
    }
    
    var themeStruct:ThemeStruct{
        ThemeStruct(name: self.unwrappedName)
    }
}
