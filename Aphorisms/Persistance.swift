//
//  Persistence.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/11/23.
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    /// Preview for Simulation
    static var preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext
        
        //Set up Dummy Quotes
//        let mockQuotes = (1..<100).map{ item in
//            var au = Author(context: viewContext)
//            au.name = Array(loremIpsumAuthorList.shuffled().prefix(2)).joined(separator:" ")
//            
//            var to = Theme(context: viewContext)
//            to.name = loremIpsumTheme.randomElement() ?? "Empty"
//            
//            var tg = loremIpsumTags.shuffled().prefix(totTags.randomElement() ?? 1).map{
//                var tempTag = Tag(context: viewContext)
//                tempTag.name = $0
//                return tempTag
//            }
//            
//            var qt = Quote(context: viewContext)
//            qt.author = au
//            qt.theme = to
//            qt.quoteText = loremIpsumList.shuffled().prefix(totWords.randomElement() ?? 10).joined(separator: " ")
//            return qt
//        }
        
        let test = Importer().decodeLocalQuotes("AZQuotes100")
        
//        for _ in 0..<10 {
//            let newItem = Item(context: viewContext)
//            newItem.timestamp = Date()
//        }
        do {
            try viewContext.save()
        } catch {
            // Replace this implementation with code to handle the error appropriately.
            // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
        return result
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "Model")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.

                /*
                 Typical reasons for an error here include:
                 * The parent directory does not exist, cannot be created, or disallows writing.
                 * The persistent store is not accessible, due to permissions or data protection when the device is locked.
                 * The device is out of space.
                 * The store could not be migrated to the current model version.
                 Check the error message to determine what the actual problem was.
                 */
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        container.viewContext.automaticallyMergesChangesFromParent = true
        
        // Merge Policy -NEW-
        container.viewContext.mergePolicy = NSMergePolicy.mergeByPropertyStoreTrump
    }
}
