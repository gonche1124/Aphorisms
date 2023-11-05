//
//  Persistence.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/11/23.
//

import CoreData
#if os(macOS)
import AppKit
#else
import UIKit
#endif

struct PersistenceController {
    static let shared = PersistenceController()
    
    ///Quote Array for testing
    static let previewQuotes:[Quote] = {
        
        let moc = PersistenceController.preview.container.viewContext
        let frq = Quote.fetchRequest()
        
        do {
            let objects = try moc.fetch(frq)
            return objects
        }catch {
            return []
        }
        
    }()
    
    
    /// Preview for Simulation
    static var preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext
        let io = Importer()
        Task{
            do {
                
                try await io.importLocalJSON("AZQuotes100Preview", using: viewContext)
                try await io.importLocalJSON("WSQuotes100Preview", using: viewContext)
                //io.mergeDuplicates(in: viewContext)

                try viewContext.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nsError = error as NSError
                fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
            }
        }

        //print(dubAuthorNames)
        //print(dubAuthorNames.count)
        
        return result
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = true) { //TODO: set to false to preserve changes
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
