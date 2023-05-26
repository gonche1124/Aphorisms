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
        self.favorite = fromStruct.favorite //?? false
        self.author = Author(fromStruct: fromStruct.author, in: context)
        self.theme = Theme(fromStruct: fromStruct.topic, in: context)
        
        for tagStruct in fromStruct.tags{
            self.addToTags(Tag(fromStruct: tagStruct, in: context))
        }
    }
    
    /// Custom errors
    enum QuoteError:Error{
        case noManagedObjectCContext
    }
    
    /// Updates the current quote from a given quoteStruct
    func update(from:QuoteStruct) throws {
        
        guard let moc = self.managedObjectContext else {
            throw QuoteError.noManagedObjectCContext
        }
        self.quoteText = from.quoteText
        self.favorite = from.favorite
        self.author =  Author(fromStruct: from.author,in: moc)
        self.theme = Theme(fromStruct: from.topic, in: moc)
        self.tags = []
        for tagS in from.tags{
            self.addToTags(Tag(fromStruct: tagS, in: moc))
        }
    }
    
    ///return a struct from the current Quote Entity.
    var quoteStruct:QuoteStruct{
        QuoteStruct(quoteText: self.unwrappedQuoteText, author: AuthorStruct(name: unwrappedAuthorName), topic: ThemeStruct(name: unwrappedTopicName), tags: self.tagArray.map{$0.tagStruct})
    }
}
