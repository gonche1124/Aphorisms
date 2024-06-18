//
//  Quote+Extensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/19/23.
//

import Foundation
import SwiftData

extension Quote{
    
    static var favoritePredicate:NSPredicate {
        NSPredicate(format: "favorite == true")
    }
    
    var unwrappedQuoteText:String{
        quoteText ?? ""
    }
    
    /// testing with a custom getter setter
    var editableQuoteText:String {
        get{
            unwrappedQuoteText
        }
        set {
            quoteText = newValue
        }
    }
    
    var unwrappedFuzzy:String{
        quoteTextFuzzy ?? ""
    }
    
    var unwrappedAuthorName:String{
        self.authorName ?? ""
        //author?.unwrappedName ?? ""
    }
    
    // MARK: - Themes
    
    //Cannot convert value of type 'Binding<NSSet?>' to expected argument type 'Binding<Set<Theme>>'
//    var themesSet:Set<Theme>{
//        get{
//            themes as? Set<Theme> ?? Set<Theme>()
//        }
//        set{
//            self.themes = newValue as NSSet
//        }
//    }
    
//    var themesArray:[Theme]{
//        return Array(themes as? Set<Theme> ?? [])
//    }
    
    var sortedThemes:[Theme]{
        themes.sorted{$0.unwrappedPrincipal > $1.unwrappedPrincipal}
        //return themesArray.sorted{$0.unwrappedPrincipal > $1.unwrappedPrincipal}
    }
    
    //MARK: - Tags
    
//    var tagSet:Set<Tag>{
//        get{
//            tags as? Set<Tag> ?? Set<Tag>()
//        }
//        set{
//            self.tags = newValue as NSSet
//        }
//    }
    
//    var tagArray:[Tag]{
//        return Array(tags as? Set<Tag> ?? [])
//    }
    
    var sortedTags:[Tag]{
        tags?.sorted{$0.unwrappedPrincipal > $1.unwrappedPrincipal} ?? []
    }
    

    
   
    
    /// Initializer from a strut.
    convenience init(fromStruct:QuoteStruct, in context:ModelContext){
        
        let newQuote = Quote(quoteText: fromStruct.quoteText)
        newQuote.favorite = fromStruct.favorite
        
        //self.quoteText = fromStruct.quoteText.trimmingCharacters(in: .whitespaces)
        //self.quoteTextFuzzy = (quoteText ?? "").fuzzyString
        //self.favorite = fromStruct.favorite //?? false
        
        //Sets Author
        let newAuthor = Author(name: fromStruct.authorName)
            //context.insert(newAuthor)
        newQuote.author = newAuthor
        
        
        
        for topic in fromStruct.topics {
            let newTopic = Theme(name: topic.name)
            //context.insert(newTopic)
            newQuote.themes.append(newTopic)
        }
        
        for tagStruct in fromStruct.tags{
            let newTag = Tag(name: tagStruct.name)
            //context.insert(newTag)
            newQuote.tags?.append(newTag)
            //self.addToTags(Tag(fromStruct: tagStruct, in: context))
        }
    }
    
    /// Custom errors
    enum QuoteError:Error{
        case noManagedObjectCContext
    }
    
    /// Updates the current quote from a given quoteStruct
    func update(from:QuoteStruct) throws {
        
//        guard let moc = self.managedObjectContext else {
//            throw QuoteError.noManagedObjectCContext
//        }
        self.quoteText = from.quoteText
        self.favorite = from.favorite
        self.author =  Author(name: from.authorName)//Author(fromStruct: from.author,in: moc)
        //self.theme = Theme(fromStruct: from.topic, in: moc)
        self.tags = [] // set to nil the array to start from scratch.
        for tagS in from.tags{
            self.tags?.append(Tag(name: tagS.name))
            //self.addToTags(Tag(fromStruct: tagS, in: moc))
        }
        
        self.themes = [] // set to nil the array to start from scratch.
        for topic in from.topics {
            self.themes.append(Theme(name: topic.name))
            //self.addToThemes(Theme(fromStruct: topic, in: moc))
        }
    }
    
    ///return a struct from the current Quote Entity.
//    var quoteStruct:QuoteStruct{
//        let tagStructArray = self.tags?.map{$0.tagStruct} ?? []//.map{$0.tagStruct}
//        let authorStruct = AuthorStruct(name: unwrappedAuthorName)
//        let topicStructArray = self.themes.map{$0.themeStruct}
//        return QuoteStruct(quoteText: self.unwrappedQuoteText, author:authorStruct, topics: topicStructArray, tags: tagStructArray)
//    }
}
