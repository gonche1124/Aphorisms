//
//  Quote+Extensions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/19/23.
//

import Foundation
import CoreData

extension Quote{
    
    static var favoritePredicate:NSPredicate {
        NSPredicate(format: "favorite == true")
    }
    
    /// is true if the object has unsaved changes and they are not null.
    var saveable:Bool{
        isUpdated && author != nil  && themes != nil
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
        author?.unwrappedName ?? ""
    }
    
    // MARK: - Bindables
    
    //Cannot convert value of type 'Binding<NSSet?>' to expected argument type 'Binding<Set<Theme>>'
    var themesSet:Set<Theme>{
        get{
            themes as? Set<Theme> ?? Set<Theme>()
        }
        set{
            self.themes = newValue as NSSet
        }
    }
    
    var tagSet:Set<Tag>{
        get{
            tags as? Set<Tag> ?? Set<Tag>()
        }
        set{
            self.tags = newValue as NSSet
        }
    }
    
//    var unwrappedTopicName:String{
//        theme?.unwrappedName ?? ""
//    }
    
    var tagArray:[Tag]{
        return Array(tags as? Set<Tag> ?? [])
    }
    
    var themesArray:[Theme]{
        return Array(themes as? Set<Theme> ?? [])
    }
    
    var sortedArray:[Tag]{
        return tagArray.sorted{$0.unwrappedPrincipal > $1.unwrappedPrincipal}
    }
    
    var sortedThemes:[Theme]{
        return themesArray.sorted{$0.unwrappedPrincipal > $1.unwrappedPrincipal}
    }
    
   
    
    /// Initializer from a strut.
    convenience init(fromStruct:QuoteStruct, in context:NSManagedObjectContext){
        self.init(context: context)
        self.quoteText = fromStruct.quoteText.trimmingCharacters(in: .whitespaces)
        self.quoteTextFuzzy = (quoteText ?? "").fuzzyString
        self.favorite = fromStruct.favorite //?? false
        self.author = Author(fromStruct: fromStruct.author, in: context)
        //self.theme = Theme(fromStruct: fromStruct.topic, in: context)
        
        for topic in fromStruct.topics {
            self.addToThemes(Theme(fromStruct: topic, in: context))
        }
        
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
        //self.theme = Theme(fromStruct: from.topic, in: moc)
        self.tags = []
        for tagS in from.tags{
            self.addToTags(Tag(fromStruct: tagS, in: moc))
        }
        
        self.themes = []
        for topic in from.topics {
            self.addToThemes(Theme(fromStruct: topic, in: moc))
        }
    }
    
    ///return a struct from the current Quote Entity.
    var quoteStruct:QuoteStruct{
        let tagStructArray = self.tagArray.map{$0.tagStruct}
        let authorStruct = AuthorStruct(name: unwrappedAuthorName)
        let topicStructArray = self.themesArray.map{$0.themeStruct}
        return QuoteStruct(quoteText: self.unwrappedQuoteText, author:authorStruct, topics: topicStructArray, tags: tagStructArray)
    }
}
