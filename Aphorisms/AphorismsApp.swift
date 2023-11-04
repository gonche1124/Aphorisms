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
                //create crud class to show here confirmation dialogs and errors
                //class also has importer and exporter
                .onAppear(){
                    loadDemoQuotes()
                }
        }
        
       
        #if os(macOS)
        Settings{
            SettingsContainer()
        }
        #endif
    }
    
    func loadDemoQuotes(){
        //background context
        let backgroundContext = persistenceController.container.newBackgroundContext()
        
        //Load dataset from AZQuotes100
        let Azquotes100 = Importer().decodeLocalQuotes("AZQuotes100")
        print("will ceate core data")
        for quote in Azquotes100{
            _ = Quote(fromStruct: quote, in: backgroundContext)
        }
        print("Did ceate core data")
        
        //Load quotes from WSQuotes100
        let Wsquotes100 = Importer().decodeLocalQuotes("WSQuotes100")
        for quote in Wsquotes100{
            _ = Quote(fromStruct: quote, in: backgroundContext)
        }
        
        //Remove Duplicated Authors, merginig its quotes.
        let dubAuthorNames :[String] = Importer().duplicates(for: Author.self, keypath: \.unwrappedFuzzy, context: backgroundContext)
        dubAuthorNames.forEach{ name in
            Importer().mergeAuthors(withName: name, context: backgroundContext)
        }
        
        //Remove Duplicated Themes, mergining its quotes
        let dubThemesNames:[String] = Importer().duplicates(for: Theme.self, keypath: \.unwrappedFuzzy, context: backgroundContext)
        dubThemesNames.forEach{ name in
            Importer().mergeTheme(withName: name, context: backgroundContext)
        }
        
        //Remove Duplicate Tags, merging its quotes
        let dubTagNames:[String] = Importer().duplicates(for: Tag.self, keypath: \.unwrappedFuzzy, context: backgroundContext)
        dubTagNames.forEach{ name in
            Importer().mergeTag(withName: name, context: backgroundContext)
        }
        
        //Remove Duplicated Quotes
        let dubQuotes:[String] = Importer().duplicates(for: Quote.self, keypath: \.unwrappedFuzzy, context: backgroundContext)
        dubQuotes.forEach{ quoteText in
           Importer().safeMergeQuotes(withText: quoteText, context: backgroundContext)
        }
        
        do{
            try backgroundContext.save()
            print("Saved DEMO")
        }catch let error as NSError{
            print("did not save DEMO:\(error), \(error.userInfo)")
           
        }
    }
}
