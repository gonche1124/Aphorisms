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
            
        }
        
    }
}
