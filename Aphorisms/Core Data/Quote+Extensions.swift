//
//  Quote+Extensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/19/23.
//

import Foundation
import CoreData

extension Quote{
    
    var unwrappedQuoteText:String{
        quoteText ?? ""
    }
    
    ///Remove de diacritics
    var unwrappedSearchName:String{
        unwrappedQuoteText.folding(options:  [.diacriticInsensitive, .widthInsensitive, .caseInsensitive], locale: .current)
    }
    
    var unwrappedAuthorName:String{
        author?.unwrappedName ?? ""
    }
    
    var unwrappedTopicName:String{
        theme?.unwrappedName ?? ""
    }
    
    var tagArray:[Tag]{
        return Array(tags as? Set<Tag> ?? [])
    }
    
    /// Initializer from a strut.
    convenience init(fromStruct:QuoteStruct, in context:NSManagedObjectContext){
        self.init(context: context)
        self.quoteText = fromStruct.quoteText
        self.favorite = fromStruct.favorite ?? false
        self.author = Author(fromStruct: fromStruct.author, in: context)
        self.theme = Theme(fromStruct: fromStruct.topic, in: context)
        
        for tagStruct in fromStruct.tags{
            self.addToTags(Tag(fromStruct: tagStruct, in: context))
        }
    }
    
    ///return a struct from the current Quote Entity.
    var quoteStruct:QuoteStruct{
        QuoteStruct(quoteText: self.unwrappedQuoteText, author: AuthorStruct(name: unwrappedAuthorName), topic: ThemeStruct(name: unwrappedTopicName), tags: self.tagArray.map{$0.tagStruct})
    }
}
