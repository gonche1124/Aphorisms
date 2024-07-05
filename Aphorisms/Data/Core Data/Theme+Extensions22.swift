//
//  Theme+Extensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/19/23.
//

import Foundation
import Algorithms
import SwiftData

extension Theme{
   
    ///Non nil name
    var unwrappedName:String{
        name ?? ""
    }
    
    var unwrappedFuzzy:String{
        nameFuzzy ?? ""
    }
    
    ///Unique list of Themes
//    var authorList:[Author]{
//        let quoteSet =  quotes as? Set<Quote> ?? []
//        return quoteSet.compactMap{$0.author}.uniqued().map{$0}
//    }
    
    /// Initializer from a Struct
//    convenience init(fromStruct:ThemeStruct, in context:NSManagedObjectContext) {
//        self.init(context: context)
//        self.name = fromStruct.name.trimmingCharacters(in: .whitespacesAndNewlines)
//        self.nameFuzzy = (name ?? "").fuzzyString
//    }
    
//    convenience init(fromStruct:ThemeStruct, in context:ModelContext) {
//        let topic = Theme(name: fromStruct.name)
//        context.insert(topic)
////        self.init(context: context)
////        self.name = fromStruct.name.trimmingCharacters(in: .whitespacesAndNewlines)
////        self.nameFuzzy = (name ?? "").fuzzyString
//    }
    
    //Returns the predicate that fetches all quotes with the given Theme
    var quotePredicate:NSPredicate{
        NSPredicate(format: "ANY themes.name == %@", unwrappedName)
    }
    
    var themeStruct:ThemeStruct{
        ThemeStruct(name: self.unwrappedName)
    }
    
}

extension Theme:Unwrappable{
    var unwrappedPrincipal: String {
        unwrappedName
    }
}

extension Theme : Related {
    var total: Int {
        Int(self.totalQuotes ?? 0)
    }
    
    var opposite: [String] {
        self.authorList.map{$0.unwrappedName}
    }
}
