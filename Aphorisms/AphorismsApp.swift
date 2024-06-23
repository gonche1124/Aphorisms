//
//  AphorismsApp.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import SwiftData

@main
struct AphorismsApp: App {
    
    //TODO: Add App VIEW Model
    
    //@State var updatter:AppModel = AppModel()
    //@State var importer:Importer = Importer(context: PersistenceController.shared.importerContext)
        
    var body: some Scene {
        WindowGroup {
            #if os(iOS)
                TabBarNavigationView()
                    .modelContainer(for: Quote.self)
            #else
                SplitView()
                    .modelContainer(for: Quote.self)
                    .onAppear(){
                        Task{
                            await loadDemoQuotes()
                        }
                        
                    }
            #endif
        }
        
//        .environment(\.managedObjectContext, persistenceController.container.viewContext)
        //.environment(\.countMOC, persistenceController.container.newBackgroundContext())
//        .onAppear(){
//            //loadDemoQuotes()
//        }
        //.environmentObject(updatter)
        //.environmentObject(importer)
        
        
        #if os(macOS)
        Settings{
            SettingsContainer()
                .frame(minWidth: 500, idealWidth: 500, minHeight: 300, idealHeight: 300)
                //.environment(\.managedObjectContext, persistenceController.container.viewContext)
                //.environmentObject(updatter)
                //.environmentObject(importer)
        }
        #endif
    }
    
    func loadDemoQuotes() async {
        
        
        guard let mc = try? ModelContainer(for: Quote.self, configurations: ModelConfiguration()) else {
            fatalError("cant create MC")
        }

        guard let asset = NSDataAsset(name: "AZQuotes100") else {
            fatalError("Missing data asset: AZQuotes100")
        }
        
        /// get URL.
//        guard let url = URL(string: "https://dummyjson.com/users") else {
//                   fatalError("There is a problem with the API URL")
//        }
        
        do{
            //let (data, _) = try await URLSession.shared.data(from: url)
            let quotes = try! JSONDecoder().decode([Quote].self, from: asset.data)
            
            //Register objects:
            for quote in quotes {
                mc.mainContext.insert(quote)
            }
            try mc.mainContext.save()
        } catch {
            print(error.localizedDescription)
        }
        
        
        //background context
        //let backgroundContext = persistenceController.container.newBackgroundContext()
        //backgroundContext.mergePolicy = NSMergePolicy.mergeByPropertyObjectTrump
//        let io = Importer(context: backgroundContext)
//        Task{
//            do{
//                //Quotes: 161, Author: 87, Themes: 168, tags 152
//                //A. A. Gil-> 16, A-trak-> 12, A triube called quest -> 1
//                try await io.importLocalJSON("AZQuotes100", using: backgroundContext)
//                try await io.importLocalJSON("WSQuotes100", using: backgroundContext)
//                
//                try backgroundContext.performAndWait{
//                    //io.mergeDuplicatesSync([.quotes], in: backgroundContext)
//                    io.mergeDuplicatesSync(in: backgroundContext)
//                    try backgroundContext.save()
//                    print("Saved loadDEMOQuotes using \(backgroundContext.userInfo)")
//                }
//               
//            }catch let error as NSError{
//                print("did not save DEMO:\(error), \(error.userInfo)")
//                print("test 2")
//            }
//        }
    }
}
