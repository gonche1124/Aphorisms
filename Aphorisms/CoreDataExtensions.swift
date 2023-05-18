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


////MARK: Custom Protocols
//protocol Unwrappable{
//
//    /// main value to display unwrapped
//    var unwrappedValue:String{ get }
//}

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
    
    //Returns the predicate that fetches all quotes with the given Theme
    var quotePredicate:NSPredicate{
        NSPredicate(format: "author.name == %@", unwrappedName)
    }
    
    /// returns a struct
    var authorStruct:AuthorStruct{
        AuthorStruct(name: self.unwrappedName)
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
    
    //Returns the predicate that fetches all quotes with the given Theme
    var quotePredicate:NSPredicate{
        NSPredicate(format: "topic.name == %@", unwrappedName)
    }
    
    var themeStruct:ThemeStruct{
        ThemeStruct(name: self.unwrappedName)
    }
    
}


//MARK: - Tag
extension Tag{
    
    ///Non nil name
    var unwrappedName:String{
        name ?? ""
    }
    
    ///Unique list of Themes
    var quoteList:[Quote]{
        let quoteSet =  quotes as? Set<Quote> ?? []
        return quoteSet.compactMap{$0}.uniqued() //Not really neccesaary
    }
    
    
    /// Initializer from a Struct
    convenience init(fromStruct:TagStruct, in context:NSManagedObjectContext) {
        self.init(context: context)
        self.name = fromStruct.name
    }
    
    //Returns the predicate that fetches all quotes with the given tag
    var quotePredicate:NSPredicate{
        NSPredicate(format: "ANY hasTags.tagName == %@", unwrappedName)
    }
    
    var tagStruct:TagStruct{
        TagStruct(name: unwrappedName)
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
    
    var unwrappedTopicName:String{
        theme?.unwrappedName ?? ""
    }
    
    var tagArray:[Tag]{
        return Array(tags as? Set<Tag> ?? [])
    }
    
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
    
    var quoteStruct:QuoteStruct{
        QuoteStruct(quoteText: self.unwrappedQuoteText, author: AuthorStruct(name: unwrappedAuthorName), topic: ThemeStruct(name: unwrappedTopicName), tags: self.tagArray.map{$0.tagStruct})
    }
}


extension NSManagedObjectContext{
    
    func totalObjects(entity:NSEntityDescription)-> Int{
        guard let name = entity.name else {
            return 0
        }
        
        let fr = NSFetchRequest<NSFetchRequestResult>(entityName: name)
        guard let tot = try? self.count(for: fr) else {
            return 0
        }
        return tot
    }
    
}
