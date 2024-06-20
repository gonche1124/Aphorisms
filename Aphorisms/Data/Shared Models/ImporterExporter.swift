////
////  ImporterExporter.swift
////  Aphorisms
////
////  Created by Andres Gonzalez Casabianca on 5/13/23.
////
//
//import Foundation
//import Algorithms
//#if os(macOS)
//import AppKit
//#else
//import UIKit
//#endif
//import OSLog
//import SwiftData
//
//
//
//class Importer:ObservableObject{
//    
//    @Published var isImportingQuotes:Bool
//    @Published var progressStatus:StatusInfo
//    @Published var isExportingQuotes:Bool
//    
//    //inner context
//    let bgContext:NSManagedObjectContext
//    
//    init(isImportingQuotes: Bool = false, 
//         isExportingQuotes:Bool = false,
//         progressStatus: StatusInfo = StatusInfo(),
//         context:NSManagedObjectContext) {
//        self.isImportingQuotes = isImportingQuotes
//        self.isExportingQuotes = isExportingQuotes
//        self.progressStatus = progressStatus
//        self.bgContext = context
//    }
//    
//    //loggin and performance
//    private static let logger = Logger(subsystem: Logger.subsystem, category: "Importer")
//    private static let signposter = OSSignposter(logger: logger)
//    
//    //let interval = Self.signposter.beginInterval("Fetching recent", id: signpostID)
//    //Self.signposter.endInterval("Fetching recent", interval)
//    //Self.signposter.endInterval("Fetching recent", interval, "\(error.localizedDescription, privacy: .public)")
//    //Self.signposter.emitEvent("Account status fetched", id: signpostID)
//    
//    // type of merge actino to execute
//    public enum mergeType:CaseIterable{
//        case authors, tags, themes, quotes
//    }
//    
//    //MARK: - Imprter
//    
//    /// imports and merges entities from local json file
//    func importLocalJSON(_ named:String, using context:ModelContext) async throws{
//        
//        await MainActor.run{
//            isImportingQuotes = true //set the flag
//        }
//        
//        try context.performAndWait{
//        
//            guard let asset = NSDataAsset(name: named) else {
//                fatalError("Missing data asset: \(named)")
//            }
//            
//            let quoteArray = try decodeQuotesFrom(data: asset.data)
//            for quote in quoteArray{
//                #warning("fix")
//                let newQuote = Quote(fromStruct: quote, in: context) //TODO: Remove context from init.
//                context.insert(newQuote)
//                //_ = Quote(fromStruct: quote, in: context)
//            }
//            
//            try context.save()
//            //mergeDuplicatesSync(in: context)
//            print("finished importing local")
//        }
//    }
//    
//    
//    nonisolated func decodeLocalQuotesTEST(_ file:String)->[QuoteStruct]{
//         
//         guard let asset = NSDataAsset(name: file) else {
//             fatalError("Missing data asset: \(file)")
//         }
//         
//         //Setups the decoder
//         let decoder = JSONDecoder()
//         guard let loaded = try? decoder.decode([QuoteStruct].self, from: asset.data) else {
//             fatalError("Failed to decode \(file) from bundle.")
//         }
//         
//         print("Imported \(file) with \(loaded.count) quotes")
//         return loaded
//     }
//    
//    /// imports and merges entities from local json file
//    func importFrom(file:URL, using context:ModelContext) async throws {
//        //update UI
//        await MainActor.run{
//            isImportingQuotes = true // setts local flag
//            progressStatus = StatusInfo(title: "Importing \(file.lastPathComponent)", subtitle: "Decoding JSON")
//        }
//        
//        let quoteArray = try decodeQuotesFrom(file)
//        
//        //Chunks & Batches
//        let batchSize = 256
//        let total = quoteArray.count
//        let numBatches = (total / batchSize) + ((total / batchSize) % batchSize > 0 ? 1 : 0)
//        
//        await MainActor.run{
//            self.progressStatus.total = Double(numBatches)
//        }
//        
//        //Iterate over the batches
//        for batchNumber in 0..<numBatches {
//            
//            // Determine the range for this batch.
//           let batchStart = batchNumber * batchSize
//           let batchEnd = batchStart + min(batchSize, total - batchNumber * batchSize)
//           let range = batchStart..<batchEnd
//            
//            // Create a batch for this range from the decoded JSON.
//            let quoteBatch = quoteArray[range]
//            
//            await MainActor.run{
//                self.progressStatus.title = "Processing Batch \(batchNumber) of \(numBatches) [\(batchNumber*batchSize) quotes]"
//                self.progressStatus.current = Double(batchNumber)
//                self.progressStatus.subtitle = "Converting to Core Data"
//            }
//            Logger.importLogger.info("Processing Batch:\(batchNumber) of \(numBatches) [\(batchNumber*batchSize) quotes]")
//            
//            try await context.perform{
//                for quote in quoteBatch{
//                    let newQuote = Quote(fromStruct: quote, in: context) //TODO: remove context from initializer
//                    context.insert(newQuote)
//                    //_ = Quote(fromStruct: quote, in: context)
//                }
//                
//                try context.save()
//                context.reset()
//            }
//            
////            //Quicker to push the merging to the end.
////            await context.perform{
////                self.mergeDuplicatesSync(in: context, withUpdates: true)
////            }
//        }
//        
//        //Quicker to push the merging to the end.
//        await context.perform{
//            self.mergeDuplicatesSync(in: context, withUpdates: true)
//        }
//    }
//    
//    //MARK: - Decoders
//    
//    /// Loads data from a remote URL and return an array of proxy structs.
//    private func decodeQuotesFrom(_ fileURL:URL) throws ->[QuoteStruct]{
//        
//        //Setups the decoder
//        Logger.importLogger.debug("will decode: \(fileURL.absoluteString)")
//        
//        let data2 = try Data(contentsOf: fileURL)
//        
//        //Setups the decoder
//        let loaded = try decodeQuotesFrom(data: data2)
//        return loaded
//    }
//    
//    private func decodeQuotesFrom(data:Data)  throws ->[QuoteStruct]{
//        
//        Logger.importLogger.debug("will decode data")
//        //Setups the decoder
//        let decoder = JSONDecoder()
//        let loaded = try decoder.decode([QuoteStruct].self, from: data)
////        guard let loaded = try? decoder.decode([QuoteStruct].self, from: data) else {
////            fatalError("Failed to decode data")
////        }
//        return loaded
//    }
//    
//    
//    //MARK: - Duplicates
//       
//    func mergeDuplicatesSync(_ forTypes: [mergeType] = mergeType.allCases, in context: NSManagedObjectContext, withUpdates:Bool = false){
//        
//        //SSets up progress
//        self.updateStatus(title:"Clean Up", total: Double(forTypes.count * 3))
//        
//        //Author
//        if forTypes.contains(.authors){
//            
//            self.updateStatus(substring: "Looking for Author duplicates", currentValue: 0)
//            
//            //Testing
////            var authorsToDelete = [NSManagedObjectID]()
////            
////            let aa = duplicates(for: Author.self, key:"nameFuzzy", in: context)
////            self.updateStatus(substring: "\(aa.count) duplicate authors found", currentValue: 1)
////            if let bb = duplicatedObjectsArray(Author.self, listOfDuplicates: aa, in: context){
////                
////                mergeAuthorsEfficiently(dictionaryOfAuthors: bb, in: context, &authorsToDelete)
////            }
//            
//            
//           
//            //
//            
//            
//            var authorsToDelete = [NSManagedObjectID]()
//            duplicates(for: Author.self, key:"nameFuzzy", in: context)
//                .forEach{ mergeAuthors(withName: $0, context: context, &authorsToDelete)}
//            
//            try? context.save()
//            self.updateStatus(substring: "Deleting \(authorsToDelete.count) duplicates", currentValue: 3)
//            deleteObjectIDS(list: authorsToDelete, in: context)
//            context.reset()
//        }
//        
//        //Remove Duplicated Themes, mergining its quotes
//        if forTypes.contains(.themes){
//            if withUpdates{
//                self.updateStatus(substring: "Looking for Theme Duplicates")
//            }
//            
//            var themesToDelete = [NSManagedObjectID]()
//            duplicates(for: Theme.self, key:"nameFuzzy", in: context)
//                .forEach{ mergeTheme(withName: $0, context: context, &themesToDelete)}
//            try? context.save()
//            deleteObjectIDS(list: themesToDelete, in: context)
//            context.reset()
//        }
//       
//        //Remove Duplicate Tags, merging its quotes
//        if forTypes.contains(.tags){
//            if withUpdates{
//                self.updateStatus(substring: "Looking for Tag Duplicates")
//            }
//            
//            var tagsToDelete = [NSManagedObjectID]()
//            duplicates(for: Tag.self, key: "nameFuzzy", in: context)
//                .forEach{mergeTag(withName: $0, context: context, &tagsToDelete)}
//            
//            try? context.save()
//            deleteObjectIDS(list: tagsToDelete, in: context)
//            context.reset()
//        }
//        
//        //Remove Duplicated Quotes
//        if forTypes.contains(.quotes){
//            
//            if withUpdates{
//                self.updateStatus(substring:  "Looking for Quote Duplicates")
//            }
//            duplicates(for: Quote.self, key:"quoteTextFuzzy", in: context)
//                .forEach{safeMergeQuotes(withText: $0, context: context)}
//            try? context.save()
//        }
//    }
//    
//    /// Finds the duplicate entities and returns the string that was used for the mathcing and dup finding
//    /// - Parameters:
//    ///   - for: Entity Type used to find duplicates
//    ///   - keypath: keypath to use to determine if there are duplcates.
//    ///   - context: managed object context used to perform the search of the dulicate entities
//    /// - Returns: Array of strings that represent the unique keys from the keypath passed that are duplicated
//    private func duplicates<T>(for: T.Type, key:String, in context:NSManagedObjectContext)->[String] where T:NSManagedObject {
//        
//        Logger.importLogger.debug("Looking for \(T.Type.self) duplicates using:\(key)")
//        //Check that the entity name is not empty
//        guard let entityName = T.entity().name else {
//            return []
//        }
//        
//        //Check that the results of the fetch request is not empty in case the user has not added a single quote.
//        let request = NSFetchRequest<NSFetchRequestResult>(entityName: entityName)
//        request.resultType = .dictionaryResultType
//        request.propertiesToGroupBy = [key]
//        
//        //Do group[ by at the store level as a dictinoary.
//        let expD = NSExpressionDescription()
//        expD.expressionResultType = .integer64AttributeType
//        expD.name = "count"
//        expD.expression = NSExpression(format:"count:(\(key))")
//        
//        request.propertiesToFetch = [key, expD]
//        request.havingPredicate = NSPredicate(format:"%@ > 1", NSExpression(forVariable: "count"))
//        
//        guard let  results = try? context.fetch(request) as? [[String:AnyObject]] else {
//            return []
//        }
//        
//        return  results.compactMap{$0[key] as? String}
//    }
//    
//    
//    /// <#Description#>
//    /// - Parameters:
//    ///   - searchString: <#searchString description#>
//    ///   - key: <#key description#>
//    ///   - context: managed object context used to perform the search of the dulicate entities
//    ///   - for: NSmangedObject type to look for
//    /// - Returns: Array of entites that satisfy the key, value prediate. if the array only has one item it will return nil
//    private func nonDuplicateEntities<T>(_ for: T.Type, with searchString:String, key:String = "nameFuzzy", in context:NSManagedObjectContext)->[T] where T:NSManagedObject{
//        
//        guard let name = T.entity().name else { return [] }
//        
//        let fr = NSFetchRequest<T>(entityName:name)
//        fr.predicate = NSPredicate(format: "%K == [cd] %@", key, searchString)
//        
//        //Set the relationships
//        if (T.entity().relationshipsByName.map{$0.0}.contains(["quotes"])){
//            fr.relationshipKeyPathsForPrefetching = ["quotes"]
//        }
//        //fr.relationshipKeyPathsForPrefetching = []
//        fr.returnsObjectsAsFaults = false
//        fr.propertiesToFetch = [key]
//
//        guard let duplicateEntities = try? context.fetch(fr), duplicateEntities.count > 1 else {
//            return []
//        }
//        return duplicateEntities
//    }
//    
//    //REGEX:::::::::::::::::
////    let query = "??bert*"
////    let request: NSFetchRequest<Person> = Person.fetchRequest()
////    request.predicate = NSPredicate(format: "name MATCHES %@", query)
//    
//    /// Batch delete an array of ObjectIDS for a given type
//    func deleteObjectIDS(list:[NSManagedObjectID], in context:NSManagedObjectContext){
//        
//        guard !list.isEmpty else { return }
//        
//        let deleteRequest = NSBatchDeleteRequest(objectIDs: list)
//        deleteRequest.resultType = .resultTypeObjectIDs
//        do {
//            // Execute the request.
//            let deleteResult = try context.execute(deleteRequest) as? NSBatchDeleteResult
//            
//            // Extract the IDs of the deleted managed objectss from the request's result.
//            if let objectIDs = deleteResult?.result as? [NSManagedObjectID] {
//                
//                // Merge the deletions into the app's managed object context.
//                //let mainContext = PersistenceController.shared.container.viewContext
//                NSManagedObjectContext.mergeChanges(
//                    fromRemoteContextSave: [NSDeletedObjectsKey: objectIDs],
//                    into: [context]
//                )
//            }
//        } catch let error as NSError{
//            // Handle any thrown errors.
//            print(error.localizedDescription)
//            print("")
//            
//        }
//        
//    }
//    
// 
//    
//    
//    private func duplicatedObjectsArray<T>(_ for:T.Type, listOfDuplicates:[String], in context:NSManagedObjectContext)-> [String:[T]]?
//    where T:NSManagedObject{
//        
//        /// get list fo objects that satisfy a given value
//        guard let name = T.entity().name else { return nil }
//        
//        let fr = NSFetchRequest<T>(entityName:name)
//        fr.returnsObjectsAsFaults = false
//        fr.predicate = NSPredicate(format: "nameFuzzy IN %@", listOfDuplicates)
//        
//        
//        /// Check if it contains a relationship called "quotes" to pre-fetch
//        if (T.entity().relationshipsByName.map{$0.0}.contains(["quotes"])){
//            fr.relationshipKeyPathsForPrefetching = ["quotes"]
//            fr.propertiesToFetch = ["name", "nameFuzzy"]
//        }else if T.entity().name == "quote" {
//            fr.relationshipKeyPathsForPrefetching = ["author", "tags", "themes"]
//        }
//        
//        /// Cnvert to array of Array based  on key-value
//        guard let duplicateEntities = try? context.fetch(fr), duplicateEntities.count > 1 else {
//            return nil
//        }
//        
//        //Convert to array of Arrays
//        let output = duplicateEntities.grouped(by: { item in
//            guard let key = item.value(forKey: "nameFuzzy") as? String else{
//                return "error"
//            }
//            return key
//        })
//        
//        return output
//    }
//    
//    //TODO: Implement
//    private func genericMergeEfficiently<T>(dictionaryObjects:[String:[T]], in context:NSManagedObjectContext, _ deleteArray: inout [NSManagedObjectID]) where T:NSManagedObject {
//        
//        /// Get to many and to one keys.
//        
//        let toMany : [String] = T.entity().relationshipsByName.filter{$1.isToMany}.map{$0.key} //T.toManyRelationshipKeys()
//        //let toOne : [String] = T.entity().relationshipsByName.filter{!$1.isToMany}.map{$0.key} //T.toOneRelationshipKeys()
//        
//       //Iterate through the group items to merge.
//        for index in dictionaryObjects.indices {
//            
//            //Set winner and delete from list
//            let winner = dictionaryObjects[index].value.first!
//            
//            for (n, item) in dictionaryObjects[index].value.enumerated() where n > 0{
//                
//                // Merges the to-many relatinships.
//                for toManyKey in toMany {
//                    if let destinationItems = item.value(forKey: toManyKey) as? [Any]{
//                        winner.mutableSetValue(forKey: toManyKey).addObjects(from: destinationItems)
//                    }
//                }
//                
//                /// To many
//             
//                
//                /// To One.
//               
//                
//                //Add to delete lits
//                deleteArray.append(item.objectID)
//            }
//        }
//    }
//    
//    
//    /// Attempt to merge data efficiently.
//    private func mergeAuthorsEfficiently(dictionaryOfAuthors:[String:[Author]], in context:NSManagedObjectContext, _ deleteArray: inout [NSManagedObjectID]){
//        
//        /// test dictionary type with a later extraction
//        ///        //Checks it is still a duplicate
//        //Logger.mergingLogger.info("Will merge author with name: \(withName)")
//    
//        self.updateStatus(substring: "Merging \(dictionaryOfAuthors.map{$0.value.count}.reduce(0,+))  authors ", currentValue: 2)
//        //Define winner and loosers
//        for var authorArray in dictionaryOfAuthors.values{
//            
//            let winner = authorArray.first!
//            authorArray.removeFirst()
//            
//            authorArray.forEach { author in
//                guard let elements = author.quotes, let quotes = elements as? Set<Quote> else {return}
//                for item in quotes {
//                    item.author = winner
//                }
//                deleteArray.append(author.objectID)
//                //context.delete(author)
//            }
//        }
//        
//
//       // Logger.mergingLogger.info("Did merge author with name: \(withName) and \(duplicateAuthors.count) duplicates")
//        ///
//        
//    }
//    
//    //Merge N Authors
//    private func mergeAuthors(withName:String, context:NSManagedObjectContext, _ deleteArray: inout [NSManagedObjectID]){
//        //Checks it is still a duplicate
//        Logger.mergingLogger.info("Will merge author with name: \(withName)")
//        var duplicateAuthors = nonDuplicateEntities(Author.self, with: withName, in: context)
//        guard !duplicateAuthors.isEmpty else {
//            Logger.mergingLogger.info("Author with name: \(withName) no longer a duplicate")
//            return
//        }
//        
//        //Define winner and loosers
//        let winner = duplicateAuthors.first!
//        duplicateAuthors.removeFirst()
//        
//        duplicateAuthors.forEach { author in
//            guard let elements = author.quotes, let quotes = elements as? Set<Quote> else {return}
//            for item in quotes {
//                item.author = winner
//            }
//            deleteArray.append(author.objectID)
//            //context.delete(author)
//        }
//        Logger.mergingLogger.info("Did merge author with name: \(withName) and \(duplicateAuthors.count) duplicates")
//    }
//    
//    
//    //Merge N Themes
//    private func mergeTheme(withName:String, context:NSManagedObjectContext, _ listToDelete: inout [NSManagedObjectID]){
//        //Checks it is still a duplicate
//        Logger.mergingLogger.info("Will merge theme with name: \(withName)")
//        var duplicateThemes = nonDuplicateEntities(Theme.self, with: withName, in: context)
//        guard !duplicateThemes.isEmpty else { return }
//        
//        //Define winner and loosers
//        let winner = duplicateThemes.first!
//        duplicateThemes.removeFirst()
//        
//        duplicateThemes.forEach { topic in
//            guard let elements = topic.quotes, let quotes = elements as? Set<Quote> else { return }
//            for quote in quotes{
//                quote.addToThemes(winner)
//            }
//            //context.delete(topic)
//            listToDelete.append(topic.objectID)
//        }
//        Logger.mergingLogger.info("Did merge theme with name: \(withName) and \(duplicateThemes.count) duplicates")
//    }
//    
//    //Merge N Tags
//    private func mergeTag(withName:String, context:NSManagedObjectContext, _ listToDelete: inout [NSManagedObjectID]){
//        //Checks it is still a duplicate
//        Logger.mergingLogger.info("Will merge tag with name: \(withName)")
//        var duplicateTags = nonDuplicateEntities(Tag.self, with: withName, in: context)
//        guard !duplicateTags.isEmpty else { return }
//        
//        //Define winner and loosers
//        let winner = duplicateTags.first!
//        duplicateTags.removeFirst()
//        duplicateTags.forEach { tag in
//            guard let elements = tag.quotes, let quotes = elements as? Set<Quote> else { return }
//            for quote in quotes{
//                quote.addToTags(winner)
//            }
//            listToDelete.append(tag.objectID)
//            //context.delete(tag)
//        }
//        Logger.mergingLogger.info("Did merge tag with name: \(withName) and \(duplicateTags.count) duplicates")
//    }
//    
//    //Merge N Quotes with a given Name if theyhave the same Author and Topic
//    private func safeMergeQuotes(withText:String, context:NSManagedObjectContext){
//        //Checks it is still a duplicate
//        Logger.mergingLogger.info("Will merge quote with name: \(withText)")
//        let fr = NSFetchRequest<Quote>(entityName: "Quote")
//        fr.predicate = NSPredicate(format: "quoteTextFuzzy == %@", withText)
//        guard var duplicateQuotes = try? context.fetch(fr), duplicateQuotes.count > 1 else {
//            return
//        }
//        
//        //Check that they have the same authors
//        let uniqueAuthors = duplicateQuotes.compactMap{$0.author?.nameFuzzy}.uniqued().map{$0}
//        guard uniqueAuthors.count == 1 else {
//            print("More than one authors for: \(withText)\nwith Authors: \(uniqueAuthors.joined(separator: "\n"))")
//            print("==")
//            return
//        }
//        
//        
//        //Define Winner
//        let winner = duplicateQuotes.first!
//        duplicateQuotes.removeFirst()
//        duplicateQuotes.forEach{ quote in
//            for tag in quote.tagArray {
//                winner.addToTags(tag)
//            }
//            
//            for topic in quote.themesArray{
//                winner.addToThemes(topic)
//            }
//            
//            context.delete(quote)
//        }
//        Logger.mergingLogger.info("Did merge quote with name: \(withText) and \(duplicateQuotes.count) duplicates")
//        
//    }
//    
//    //MARK: - Support
//    func updateStatus(substring:String? = nil, currentValue:Double? = nil, title:String?=nil, total:Double? = nil){
//        Task{ await MainActor.run{
//            //Update subtitle
//            if let substring{ self.progressStatus.subtitle = substring}
//            
//            if let title{ self.progressStatus.title = title }
//            
//            if let currentValue { self.progressStatus.current = currentValue }
//            
//            if let total { self.progressStatus.total = total }
//            
//            }
//        }
//    }
//    
//    //MARK: - Export
//    func encodeQuotes(predicate:NSPredicate = NSPredicate(value: true))->Data?{
//        
//        //Update teh status
//        self.updateStatus(substring: "Export Quotes", title: "Fetching quotes")
//        
//        
//        let allQuotes = self.allQuotes(predicate: predicate)
//        var structsQuotes = allQuotes.map{$0.quoteStruct}
//        structsQuotes = structsQuotes.sorted{$0.authorName > $1.authorName}
//        Logger.importLogger.info("Converted \(structsQuotes.count) quotes to structs")
//        
//        self.updateStatus(substring: "Export Quotes", title: "Enconding quotes")
//
//        let encoder = JSONEncoder()
//        encoder.outputFormatting = .prettyPrinted
//        do {
//            let quoteData = try encoder.encode(structsQuotes)
//            Logger.importLogger.info("Encoded the data to export")
//            self.updateStatus(substring: "Encoded quotes", title: "Exporting Quotes")
//            return quoteData
//        }catch{
//            Logger.importLogger.error("Error enconding the quotes")
//        }
//       
//        return nil
//    }
//    
//    // Exports an array of quotes with a given predicate.
//    func allQuotes(predicate:NSPredicate = NSPredicate(value: true))->[Quote]{
//        
//        let frqAll = Quote.fetchRequest()
//        frqAll.predicate = predicate
//        guard let allQ = try? bgContext.fetch(frqAll) else {
//            return []
//        }
//        Logger.coreData.info("Fetched \(allQ.count) quotes for predicate: \(predicate.description)")
//        return allQ
//    }
//    
//    // NOTES: HOW TO HANDEL DUPLICATE QUOTES WITH DIFFERENT AUTHORS?
//    // NOTES: Should the model have a one to many relatinship to themes? or should excesive themes become Tags?
//    
//    
//}
//
////private func deduplicateAndWait(tagObjectIDs: [NSManagedObjectID]) {
////    // Make any store changes on a background context
////    let taskContext = persistentContainer.backgroundContext()
////
////    // Use performAndWait because each step relies on the sequence.
////    // Because historyQueue runs in the background, waiting won’t block the main queue.
////    taskContext.performAndWait {
////        tagObjectIDs.forEach { tagObjectID in
////            deduplicate(tagObjectID: tagObjectID, performingContext: taskContext)
////        }
////        // Save the background context to trigger a notification and merge the result into the viewContext.
////        taskContext.save(with: .deduplicate)
////    }
////}
////
/////**
//// Deduplicate a single tag.
//// */
////private func deduplicate(tagObjectID: NSManagedObjectID, performingContext: NSManagedObjectContext) {
////    guard let tag = performingContext.object(with: tagObjectID) as? Tag,
////        let tagName = tag.name else {
////        fatalError("###\(#function): Failed to retrieve a valid tag with ID: \(tagObjectID)")
////    }
////
////    // Fetch all tags with the same name, sorted by uuid.
////    let fetchRequest: NSFetchRequest<Tag> = Tag.fetchRequest()
////    fetchRequest.sortDescriptors = [NSSortDescriptor(key: Schema.Tag.uuid.rawValue, ascending: true)]
////    fetchRequest.predicate = NSPredicate(format: "\(Schema.Tag.name.rawValue) == %@", tagName)
////
////    // Return if there are no duplicates.
////    guard var duplicatedTags = try? performingContext.fetch(fetchRequest), duplicatedTags.count > 1 else {
////        return
////    }
////    print("###\(#function): Deduplicating tag with name: \(tagName), count: \(duplicatedTags.count)")
////
////    // Pick the first tag as the winner.
////    let winner = duplicatedTags.first!
////    duplicatedTags.removeFirst()
////    remove(duplicatedTags: duplicatedTags, winner: winner, performingContext: performingContext)
////}
////
/////**
//// Remove duplicate tags from their respective posts, replacing them with the winner.
//// */
////private func remove(duplicatedTags: [Tag], winner: Tag, performingContext: NSManagedObjectContext) {
////    duplicatedTags.forEach { tag in
////        defer { performingContext.delete(tag) }
////        guard let posts = tag.posts else { return }
////
////        for case let post as Post in posts {
////            if let mutableTags: NSMutableSet = post.tags?.mutableCopy() as? NSMutableSet {
////                if mutableTags.contains(tag) {
////                    mutableTags.remove(tag)
////                    mutableTags.add(winner)
////                }
////            }
////        }
////    }
////}
////
////
////
////
////
//////from URL JSON to Structs
////
////
//////From Structs to Core Data
////
//////Read asset from the Assets file
