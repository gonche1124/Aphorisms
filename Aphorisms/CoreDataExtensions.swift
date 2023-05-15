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
    
    /// Initializer from a Struct
    convenience init(fromStruct:AuthorStruct, in context:NSManagedObjectContext) {
        self.init(context: context)
        self.name = fromStruct.name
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
    
    /// Initializer from a Struct
    convenience init(fromStruct:ThemeStruct, in context:NSManagedObjectContext) {
        self.init(context: context)
        self.name = fromStruct.name
    }
    
}

//MARK: - Tag
extension Tag{
    
    ///Non nil name
    var unwrappedName:String{
        name ?? ""
    }
    
    ///Unique list of Themes
//    var authorList:[Author]{
//        let quoteSet =  quotes as? Set<Quote> ?? []
//        return quoteSet.compactMap{$0.author}.uniqued()
//    }
    
    
    /// Initializer from a Struct
    convenience init(fromStruct:TagStruct, in context:NSManagedObjectContext) {
        self.init(context: context)
        self.name = fromStruct.name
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
    
    convenience init(fromStruct:QuoteStruct, in context:NSManagedObjectContext){
        self.init(context: context)
        self.quoteText = fromStruct.quoteText
        self.favorite = fromStruct.favorite ?? false
        self.author = Author(fromStruct: fromStruct.author, in: context)
        self.theme = Theme(fromStruct: fromStruct.topic, in: context)
        
        
    }
}
