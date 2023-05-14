//
//  CoreDataExtensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/13/23.
//

import Foundation
import CoreData
//import Algorithms

///MOve to Swift file with extensions
///Algorithms package uses custom types that are hard to use with
extension Sequence where Element: Hashable {
    func uniqued() -> [Element] {
        var set = Set<Element>()
        return filter { set.insert($0).inserted }
    }
}

//MARK: - Author
extension Author{
    
    ///Non nil name
    var unwrappedName:String{
        name ?? ""
    }
    
    ///Unique list of Themes
    var themeList:[Theme]{
        let quoteSet =  quotes as? Set<Quote> ?? []
        return quoteSet.compactMap{$0.theme}.uniqued()
    }
}

//MARK: - Theme
extension Theme{
   
    ///Non nil name
    var unwrappedName:String{
        name ?? ""
    }
    
    ///Unique list of Themes
    var authorList:[Author]{
        let quoteSet =  quotes as? Set<Quote> ?? []
        return quoteSet.compactMap{$0.author}.uniqued()
    }
    
}

//MARK: - Quote
extension Quote{
    
    var unwrappedQuoteText:String{
        quoteText ?? ""
    }
    
    var unwrappedAuthorName:String{
        author?.unwrappedName ?? ""
    }
    
}
