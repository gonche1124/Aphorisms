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
import OSLog



class Importer:ObservableObject{
    
    @Published var isImportingQuotes:Bool
    @Published var progressStatus:StatusInfo
    @Published var isExportingQuotes:Bool
    
    //inner context
    let bgContext:NSManagedObjectContext
    
    init(isImportingQuotes: Bool = false, 
         isExportingQuotes:Bool = false,
         progressStatus: StatusInfo = StatusInfo(),
         context:NSManagedObjectContext) {
        self.isImportingQuotes = isImportingQuotes
        self.isExportingQuotes = isExportingQuotes
        self.progressStatus = progressStatus
        self.bgContext = context
    }
    
    //loggin and performance
    private static let logger = Logger(subsystem: Logger.subsystem, category: "Importer")
    private static let signposter = OSSignposter(logger: logger)
    
    //let interval = Self.signposter.beginInterval("Fetching recent", id: signpostID)
    //Self.signposter.endInterval("Fetching recent", interval)
    //Self.signposter.endInterval("Fetching recent", interval, "\(error.localizedDescription, privacy: .public)")
    //Self.signposter.emitEvent("Account status fetched", id: signpostID)
    
    // type of merge actino to execute
    public enum mergeType:CaseIterable{
        case authors, tags, themes, quotes
    }
    
    //MARK: - Imprter
    
    /// imports and merges entities from local json file
    func importLocalJSON(_ named:String, using context:NSManagedObjectContext) async throws{
        
        await MainActor.run{
            isImportingQuotes = true //set the flag
        }
        
        try context.performAndWait{
        
            guard let asset = NSDataAsset(name: named) else {
                fatalError("Missing data asset: \(named)")
            }
            
            let quoteArray = try decodeQuotesFrom(data: asset.data)
            for quote in quoteArray{
                _ = Quote(fromStruct: quote, in: context)
            }
            mergeDuplicatesSync(in: context)
            print("finished importing local")
        }
    }
    
    
    nonisolated func decodeLocalQuotesTEST(_ file:String)->[QuoteStruct]{
         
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
    
    /// imports and merges entities from local json file
    func importFrom(file:URL, using context:NSManagedObjectContext) async throws {
        //update UI
        await MainActor.run{
            isImportingQuotes = true // setts local flag
            progressStatus = StatusInfo(title: "Importing \(file.lastPathComponent)", subtitle: "Decoding JSON")
        }
        
        let quoteArray = try decodeQuotesFrom(file)
        
        //Chunks & Batches
        let batchSize = 700//256
        let total = quoteArray.count
        let numBatches = (total / batchSize) + ((total / batchSize) % batchSize > 0 ? 1 : 0)
        
        await MainActor.run{
            self.progressStatus.total = Double(numBatches)
        }
        
        //Iterate over the batches
        for batchNumber in 0..<numBatches {
            
            // Determine the range for this batch.
           let batchStart = batchNumber * batchSize
           let batchEnd = batchStart + min(batchSize, total - batchNumber * batchSize)
           let range = batchStart..<batchEnd
            
            // Create a batch for this range from the decoded JSON.
            let quoteBatch = quoteArray[range]
            
            await MainActor.run{
                self.progressStatus.title = "Processing Batch \(batchNumber) of \(numBatches) [\(batchNumber*batchSize) quotes]"
                self.progressStatus.current = Double(batchNumber)
                self.progressStatus.subtitle = "Converting to Core Data"
            }
            Logger.importLogger.info("Processing Batch:\(batchNumber) of \(numBatches) [\(batchNumber*batchSize) quotes]")
            
            try await context.perform{
                for quote in quoteBatch{
                    _ = Quote(fromStruct: quote, in: context)
                }
                
                self.mergeDuplicatesSync(in: context, withUpdates: true)
                
                try context.save()
                context.reset()
            }
        }
    }
    
    //MARK: - Decoders
    
    /// Loads data from a remote URL and return an array of proxy structs.
    private func decodeQuotesFrom(_ fileURL:URL) throws ->[QuoteStruct]{
        
        //Setups the decoder
        Logger.importLogger.debug("will decode: \(fileURL.absoluteString)")
        
        let data2 = try Data(contentsOf: fileURL)
        
        //Setups the decoder
        let loaded = try decodeQuotesFrom(data: data2)
        return loaded
    }
    
    private func decodeQuotesFrom(data:Data)  throws ->[QuoteStruct]{
        
        Logger.importLogger.debug("will decode data")
        //Setups the decoder
        let decoder = JSONDecoder()
        let loaded = try decoder.decode([QuoteStruct].self, from: data)
//        guard let loaded = try? decoder.decode([QuoteStruct].self, from: data) else {
//            fatalError("Failed to decode data")
//        }
        return loaded
    }
    
    
    //MARK: - Duplicates
    
    func mergeDuplicates(_ forTypes: [mergeType] = mergeType.allCases, in context: NSManagedObjectContext, withUpdates:Bool = false) async{
        
        //Author
        if forTypes.contains(.authors){
            if withUpdates{
                await MainActor.run{
                    self.progressStatus.subtitle = "Looking for Author duplicates"
                }
            }
            
            duplicates(for: Author.self, keypath: \.unwrappedFuzzy, in: context)
                .forEach{ mergeAuthors(withName: $0, context: context)}
        }
        
        //Remove Duplicated Themes, mergining its quotes
        if forTypes.contains(.themes){
            if withUpdates{
                await MainActor.run{
                    self.progressStatus.subtitle = "Looking for Theme Duplicates"
                }
            }
            duplicates(for: Theme.self, keypath: \.unwrappedFuzzy, in: context)
                .forEach{ mergeTheme(withName: $0, context: context)}
        }
       
        //Remove Duplicate Tags, merging its quotes
        if forTypes.contains(.tags){
            if withUpdates{
                await MainActor.run{
                    self.progressStatus.subtitle = "Looking for Tag Duplicates"
                }
            }
            duplicates(for: Tag.self, keypath: \.unwrappedFuzzy, in: context)
                .forEach{mergeTag(withName: $0, context: context)}
        }
        
        //Remove Duplicated Quotes
        if forTypes.contains(.quotes){
            if withUpdates{
                await MainActor.run{
                    self.progressStatus.subtitle = "Looking for Quote Duplicates"
                }
            }
            duplicates(for: Quote.self, keypath: \.unwrappedFuzzy, in: context)
                .forEach{safeMergeQuotes(withText: $0, context: context)}
        }
    }
    
    func mergeDuplicatesSync(_ forTypes: [mergeType] = mergeType.allCases, in context: NSManagedObjectContext, withUpdates:Bool = false){
        
        //Author
        if forTypes.contains(.authors){
            if withUpdates{
                Task{ await MainActor.run{
                    self.progressStatus.subtitle = "Looking for Author duplicates"
                    }
                }
            }
            
            duplicates(for: Author.self, keypath: \.unwrappedFuzzy, in: context)
                .forEach{ mergeAuthors(withName: $0, context: context)}
        }
        
        //Remove Duplicated Themes, mergining its quotes
        if forTypes.contains(.themes){
            if withUpdates{
                Task{
                   await MainActor.run{
                       self.progressStatus.subtitle = "Looking for Theme Duplicates"
                   }
                }
            }
            duplicates(for: Theme.self, keypath: \.unwrappedFuzzy, in: context)
                .forEach{ mergeTheme(withName: $0, context: context)}
        }
       
        //Remove Duplicate Tags, merging its quotes
        if forTypes.contains(.tags){
            if withUpdates{
                Task{
                    await MainActor.run{
                        self.progressStatus.subtitle = "Looking for Tag Duplicates"
                    }
                }
            }
            duplicates(for: Tag.self, keypath: \.unwrappedFuzzy, in: context)
                .forEach{mergeTag(withName: $0, context: context)}
        }
        
        //Remove Duplicated Quotes
        if forTypes.contains(.quotes){
            if withUpdates{
                Task{
                    await MainActor.run{
                        self.progressStatus.subtitle = "Looking for Quote Duplicates"
                    }
                }
               
            }
            duplicates(for: Quote.self, keypath: \.unwrappedFuzzy, in: context)
                .forEach{safeMergeQuotes(withText: $0, context: context)}
        }
    }
    
    /// Finds the duplicate entities and returns the string that was used for the mathcing and dup finding
    /// - Parameters:
    ///   - for: Entity Type used to find duplicates
    ///   - keypath: keypath to use to determine if there are duplcates.
    ///   - context: managed object context used to perform the search of the dulicate entities
    /// - Returns: Array of strings that represent the unique keys from the keypath passed that are duplicated
    private func duplicates<T>(for: T.Type, keypath:KeyPath<T, String>, in context:NSManagedObjectContext)->[String] where T:NSManagedObject {
        Logger.importLogger.debug("Looking for \(T.Type.self) duplicates using:\(keypath.debugDescription)")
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
        
        Logger.importLogger.debug("Did find \(duplicateValues.count) duplicates for \(T.Type.self) using:\(keypath.debugDescription)")
        return Array(duplicateValues)
        
    }
    
    
    /// <#Description#>
    /// - Parameters:
    ///   - searchString: <#searchString description#>
    ///   - key: <#key description#>
    ///   - context: managed object context used to perform the search of the dulicate entities
    ///   - for: <#for description#>
    /// - Returns: Array of entites that satisfy the key, value prediate. if the array only has one item it will return nil
    private func nonDuplicateEntities<T>(_ for: T.Type, with searchString:String, key:String = "nameFuzzy", in context:NSManagedObjectContext)->[T] where T:NSManagedObject{
        
        guard let name = T.entity().name else { return [] }
        
        let fr = NSFetchRequest<T>(entityName:name)
        fr.predicate = NSPredicate(format: "%K == [cd] %@", key, searchString)
        guard let duplicateEntities = try? context.fetch(fr), duplicateEntities.count > 1 else {
            return []
        }
        return duplicateEntities
    }
    
    //Merge N Authors
    private func mergeAuthors(withName:String, context:NSManagedObjectContext){
        //Checks it is still a duplicate
        Logger.mergingLogger.info("Will merge author with name: \(withName)")
        var duplicateAuthors = nonDuplicateEntities(Author.self, with: withName, in: context)
        guard !duplicateAuthors.isEmpty else {
            Logger.mergingLogger.info("Author with name: \(withName) no longer a duplicate")
            return
        }
        
        //Define winner and loosers
        let winner = duplicateAuthors.first!
        duplicateAuthors.removeFirst()
        
        duplicateAuthors.forEach { author in
            guard let elements = author.quotes, let quotes = elements as? Set<Quote> else {return}
            for item in quotes {
                item.author = winner
            }
            context.delete(author)
        }
        Logger.mergingLogger.info("Did merge author with name: \(withName) and \(duplicateAuthors.count) duplicates")
    }
    
    
    //Merge N Themes
    private func mergeTheme(withName:String, context:NSManagedObjectContext){
        //Checks it is still a duplicate
        var duplicateThemes = nonDuplicateEntities(Theme.self, with: withName, in: context)
        guard !duplicateThemes.isEmpty else { return }
        
        //Define winner and loosers
        let winner = duplicateThemes.first!
        duplicateThemes.removeFirst()
        
        duplicateThemes.forEach { topic in
            guard let elements = topic.quotes, let quotes = elements as? Set<Quote> else { return }
            for quote in quotes{
                quote.addToThemes(winner)
            }
            context.delete(topic)
        }
    }
    
    //Merge N Tags
    private func mergeTag(withName:String, context:NSManagedObjectContext){
        //Checks it is still a duplicate
        var duplicateTags = nonDuplicateEntities(Tag.self, with: withName, in: context)
        guard !duplicateTags.isEmpty else { return }
        
        //Define winner and loosers
        let winner = duplicateTags.first!
        duplicateTags.removeFirst()
        duplicateTags.forEach { tag in
            guard let elements = tag.quotes, let quotes = elements as? Set<Quote> else { return }
            for quote in quotes{
                quote.addToTags(winner)
            }
            context.delete(tag)
        }
    }
    
    //Merge N Quotes with a given Name if theyhave the same Author and Topic
    private func safeMergeQuotes(withText:String, context:NSManagedObjectContext){
        //Checks it is still a duplicate
        let fr = NSFetchRequest<Quote>(entityName: "Quote")
        fr.predicate = NSPredicate(format: "quoteTextFuzzy == %@", withText)
        guard var duplicateQuotes = try? context.fetch(fr), duplicateQuotes.count > 1 else {
            return
        }
        
        //Check that they have the same authors
        let uniqueAuthors = duplicateQuotes.compactMap{$0.author?.nameFuzzy}.uniqued().map{$0}
        guard uniqueAuthors.count == 1 else {
            print("More than one authors for: \(withText)")
            print("==")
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
    
    //MARK: - Rules
    
    
    //MARK: - Export
    func encodeQuotes(predicate:NSPredicate = NSPredicate(value: true))->Data?{
        
        let allQuotes = self.allQuotes(predicate: predicate)
        var structsQuotes = allQuotes.map{$0.quoteStruct}
        structsQuotes = structsQuotes.sorted{$0.authorName > $1.authorName}
        Logger.importLogger.info("Converted \(structsQuotes.count) quotes to structs")

        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted
        do {
            let quoteData = try encoder.encode(structsQuotes)
            Logger.importLogger.info("Encoded the data to export")
            return quoteData
        }catch{
            Logger.importLogger.error("Error enconding the quotes")
        }
       
        return nil
    }
    
    // Exports an array of quotes with a given predicate.
    func allQuotes(predicate:NSPredicate = NSPredicate(value: true))->[Quote]{
        
        let frqAll = Quote.fetchRequest()
        frqAll.predicate = predicate
        guard let allQ = try? bgContext.fetch(frqAll) else {
            return []
        }
        Logger.coreData.info("Fetched \(allQ.count) quotes for predicate: \(predicate.description)")
        return allQ
    }
    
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
