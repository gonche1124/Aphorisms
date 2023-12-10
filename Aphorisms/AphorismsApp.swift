//
//  AphorismsApp.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

@main
struct AphorismsApp: App {
    
    //TODO: Add App VIEW Model
    
    @StateObject var updatter:AppModel = AppModel()
    @StateObject var importer:Importer = Importer(context: PersistenceController.shared.container.newBackgroundContext())
    
    let persistenceController = PersistenceController.shared
    
    var body: some Scene {
        WindowGroup {
            SplitView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environment(\.countMOC, persistenceController.container.newBackgroundContext())
                .onAppear(){
                    loadDemoQuotes()
                }
        }
        .environmentObject(updatter)
        .environmentObject(importer)
        
        
        #if os(macOS)
        Settings{
            SettingsContainer()
                //.frame(width: 500, height: 300)
                .frame(minWidth: 500, idealWidth: 500, minHeight: 300, idealHeight: 300)
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(updatter)
                .environmentObject(importer)
        }
        #endif
    }
    
    func loadDemoQuotes(){
        //background context
        let backgroundContext = persistenceController.container.newBackgroundContext()
        let io = Importer(context: backgroundContext)
        Task{
            do{
                
                try await io.importLocalJSON("AZQuotes100", using: backgroundContext)
                try await io.importLocalJSON("WSQuotes100", using: backgroundContext)
                
                //io.mergeDuplicates(in: backgroundContext)
                try backgroundContext.performAndWait{
                    try backgroundContext.save()
                    print("Saved loadDEMOQuotes using \(backgroundContext.userInfo)")
                }
               
            }catch let error as NSError{
                print("did not save DEMO:\(error), \(error.userInfo)")
               
            }
        }
    }
}
