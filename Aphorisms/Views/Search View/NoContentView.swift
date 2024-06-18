//
//  NoContentView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 2/11/24.
//

import SwiftUI
import SwiftData

struct NoContentView<CoreEntity:PersistentModel>: View {
    
    //Environment Variables
    @EnvironmentObject var appModel: AppModel
    @Environment(\.modelContext) private var modelContext
    
    var searchString:String = ""
    
    var body: some View {
        
        ContentUnavailableView(label: {
            Label("no results for \(searchString)", systemImage: "magnifyingglass")
        }, description: {
            Text("Check the spelling, try a new search, or create a new one")
            #warning("Implement")//\(CoreEntity.persistentModelID.entityName)")
        }, actions: {
            Button(action: createNewEntityFromSearchString, label: {
                Label("Create with: \(searchString)", systemImage: "plus")
            })
        })
    }
    
    /// Creates a new entity with the given search string an shoes the dialog to edit.
    func createNewEntityFromSearchString(){
        #warning("Implement")
//        let newEntity = updaterType(create: CoreEntity.self, withValue: searchString, in: moc)
//        appModel.updateEntity = newEntity
    }
}

#warning("Implement")
//#Preview {
//    NoContentView()
//}
