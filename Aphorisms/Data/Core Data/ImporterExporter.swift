//
//  ImporterExporter.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/13/23.
//

import Foundation
import CoreData
import Algorithms
#if os(macOS)
import AppKit
#else
import UIKit
#endif


//TODO: Implement

struct Importer{
    
    var url:String = ""
    
    /// Load a dta asset from the catalog withg a given string
    func decodeLocalQuotes(_ file:String)->[QuoteStruct]{
        
        guard let asset = NSDataAsset(name: file) else {
            fatalError("Missing data asset: \(file)")
        }
        
        //Setups the decoder
        let decoder = JSONDecoder()
        guard let loaded = try? decoder.decode([QuoteStruct].self, from: asset.data) else {
            fatalError("Failed to decode \(file) from bundle.")
        }
        
        print("Imported \(file) with \(loaded.count) quotes")
        return loaded
    }
    
    /// Loads data from a remote URL
    func decodeRemoteQuotes(_ file:URL)->[QuoteStruct]{
        print("TODO: ")
        return []
    }
    
    
    /// Gets the list of duplicate entities and returns the keypath passed as parameter.
    func duplicateEntities<T>(for: T.Type, keypath:KeyPath<T, String>, context:NSManagedObjectContext)->[String] where T:NSManagedObject {
        //Check that the entity name is not empty
        guard let entityName = T.entity().name else {
            return []
        }
        //Check that the results of the fetch request is not empty in case the user has not added a single quote.
        let request = NSFetchRequest<T>(entityName: entityName)
        guard let  results = try? context.fetch(request) else {
            return []
        }
        
        // Filters the list for duplicates
        let grouppedArray = Dictionary(results.map{($0[keyPath: keypath], 1)}, uniquingKeysWith: +)
        let duplicateValues = grouppedArray.filter{$1 > 1}.keys
        return Array(duplicateValues)
        
    }
    
    //Merge N Authors
    func mergeAuthors(withName:String, context:NSManagedObjectContext){
        //Checks it is still a duplicate
        let fr = NSFetchRequest<Author>(entityName: "Author")
        fr.predicate = NSPredicate(format: "nameFuzzy == [cd] %@", withName)
        guard var duplicateAuthors = try? context.fetch(fr), duplicateAuthors.count > 1 else {
            return
        }
        
        //Define winner and loosers
        let winner = duplicateAuthors.first!
        duplicateAuthors.removeFirst()
        
        duplicateAuthors.forEach { author in
            guard let quotes = author.quotes else { return }
            for case let quote as Quote in quotes{
                quote.author = winner
                //context.delete(author)
            }
            context.delete(author)
        }
        
    }
    
    
    //Merge N Themes
    func mergeTheme(withName:String, context:NSManagedObjectContext){
        //Checks it is still a duplicate
        let fr = NSFetchRequest<Theme>(entityName: "Theme")
        fr.predicate = NSPredicate(format: "nameFuzzy == %@", withName)
        guard var duplicateThemes = try? context.fetch(fr), duplicateThemes.count > 1 else {
            return
        }
        
        //Define winner and loosers
        let winner = duplicateThemes.first!
        duplicateThemes.removeFirst()
        duplicateThemes.forEach { topic in
            guard let quotes = topic.quotes else { return }
            for case let quote as Quote in quotes{
                quote.addToThemes(winner)
                //quote.theme = winner
                //context.delete(topic)
            }
            context.delete(topic)
        }
        
    }
    
    //Merge N Tags
    func mergeTag(withName:String, context:NSManagedObjectContext){
        //Checks it is still a duplicate
        let fr = NSFetchRequest<Tag>(entityName: "Tag")
        fr.predicate = NSPredicate(format: "nameFuzzy == %@", withName)
        guard var duplicateTags = try? context.fetch(fr), duplicateTags.count > 1 else {
            return
        }
        
        //Define winner and loosers
        let winner = duplicateTags.first!
        duplicateTags.removeFirst()
        duplicateTags.forEach { tag in
            guard let quotes = tag.quotes else { return }
            for case let quote as Quote in quotes{
                quote.addToTags(winner)
                //quote.addToTags(tag) = winner
                //context.delete(tag)
            }
            context.delete(tag)
        }
        
    }
    
    //Merge N Quotes with a given Name if theyhave the same Author and Topic
    func safeMergeQuotes(withText:String, context:NSManagedObjectContext){
        //Checks it is still a duplicate
        let fr = NSFetchRequest<Quote>(entityName: "Quote")
        fr.predicate = NSPredicate(format: "quoteTextFuzzy == %@", withText)
        guard var duplicateQuotes = try? context.fetch(fr), duplicateQuotes.count > 1 else {
            return
        }
        
        //Check that they have the same authors
        let uniqueAuthors = duplicateQuotes.compactMap{$0.author?.nameFuzzy}.uniqued().map{$0}
        guard uniqueAuthors.count == 1 else {
            print("More than one authors")
            return
        }
        
        
        //Define Winner
        let winner = duplicateQuotes.first!
        duplicateQuotes.removeFirst()
        duplicateQuotes.forEach{ quote in
            for tag in quote.tagArray {
                winner.addToTags(tag)
            }
            
            for topic in quote.themesArray{
                winner.addToThemes(topic)
            }
            
            context.delete(quote)
        }
        
        
    }
    
    //MARK: - Export
    func exportAllQuotes()->Data?{
        let bgContext = PersistenceController.shared.container.newBackgroundContext()
        let frqAll = Quote.fetchRequest()
        do{
            let allQuotes = try bgContext.fetch(frqAll)
            print("fetched \(allQuotes.count) quotes")
            var structsQuotes = allQuotes.map{$0.quoteStruct}
            structsQuotes = structsQuotes.sorted{$0.authorName > $1.authorName}
            print("converted \(structsQuotes.count) quotes")
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            do {
                let quoteData = try encoder.encode(structsQuotes)
                print("encoded data")
                return quoteData
            }catch{
                print("Cant encode")
            }
        }catch{
            print("Error fetching objects")
        } 
        return nil
    }
    
//    init(context:NSManagedObjectContext) {
//        let model = context.persistentStoreCoordinator?.managedObjectModel
//        let firstEntity = model?.entities.first
//        let what = firstEntity?.toManyRelationshipKeys
//
//    }
    
    // NOTES: HOW TO HANDEL DUPLICATE QUOTES WITH DIFFERENT AUTHORS?
    // NOTES: Should the model have a one to many relatinship to themes? or should excesive themes become Tags?
    
    
}

//private func deduplicateAndWait(tagObjectIDs: [NSManagedObjectID]) {
//    // Make any store changes on a background context
//    let taskContext = persistentContainer.backgroundContext()
//
//    // Use performAndWait because each step relies on the sequence.
//    // Because historyQueue runs in the background, waiting won’t block the main queue.
//    taskContext.performAndWait {
//        tagObjectIDs.forEach { tagObjectID in
//            deduplicate(tagObjectID: tagObjectID, performingContext: taskContext)
//        }
//        // Save the background context to trigger a notification and merge the result into the viewContext.
//        taskContext.save(with: .deduplicate)
//    }
//}
//
///**
// Deduplicate a single tag.
// */
//private func deduplicate(tagObjectID: NSManagedObjectID, performingContext: NSManagedObjectContext) {
//    guard let tag = performingContext.object(with: tagObjectID) as? Tag,
//        let tagName = tag.name else {
//        fatalError("###\(#function): Failed to retrieve a valid tag with ID: \(tagObjectID)")
//    }
//
//    // Fetch all tags with the same name, sorted by uuid.
//    let fetchRequest: NSFetchRequest<Tag> = Tag.fetchRequest()
//    fetchRequest.sortDescriptors = [NSSortDescriptor(key: Schema.Tag.uuid.rawValue, ascending: true)]
//    fetchRequest.predicate = NSPredicate(format: "\(Schema.Tag.name.rawValue) == %@", tagName)
//
//    // Return if there are no duplicates.
//    guard var duplicatedTags = try? performingContext.fetch(fetchRequest), duplicatedTags.count > 1 else {
//        return
//    }
//    print("###\(#function): Deduplicating tag with name: \(tagName), count: \(duplicatedTags.count)")
//
//    // Pick the first tag as the winner.
//    let winner = duplicatedTags.first!
//    duplicatedTags.removeFirst()
//    remove(duplicatedTags: duplicatedTags, winner: winner, performingContext: performingContext)
//}
//
///**
// Remove duplicate tags from their respective posts, replacing them with the winner.
// */
//private func remove(duplicatedTags: [Tag], winner: Tag, performingContext: NSManagedObjectContext) {
//    duplicatedTags.forEach { tag in
//        defer { performingContext.delete(tag) }
//        guard let posts = tag.posts else { return }
//
//        for case let post as Post in posts {
//            if let mutableTags: NSMutableSet = post.tags?.mutableCopy() as? NSMutableSet {
//                if mutableTags.contains(tag) {
//                    mutableTags.remove(tag)
//                    mutableTags.add(winner)
//                }
//            }
//        }
//    }
//}
//
//
//
//
//
////from URL JSON to Structs
//
//
////From Structs to Core Data
//
////Read asset from the Assets file
