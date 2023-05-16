//
//  AphorismsApp.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

@main
struct AphorismsApp: App {
    
    let persistenceController = PersistenceController.shared
    
    var body: some Scene {
        WindowGroup {
            SplitView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .onAppear(){
                    loadDemoQuotes()
                }
            
        }
        
        
        
    }
    
    func loadDemoQuotes(){
        //Load Dummy dataset from AZQuotes100
        let Azquotes100 = Importer().decodeLocalQuotes("AZQuotes100")
        for quote in Azquotes100{
            _ = Quote(fromStruct: quote, in: persistenceController.container.viewContext)
        }
        
        //Load dummyquotes from WSQuotes100
        let Wsquotes100 = Importer().decodeLocalQuotes("WSQuotes100")
        for quote in Wsquotes100{
            _ = Quote(fromStruct: quote, in: persistenceController.container.viewContext)
        }
        
        try? persistenceController.container.viewContext.save()
    }
}
