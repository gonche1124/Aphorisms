//
//  NoContentView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 2/11/24.
//

import SwiftUI
import CoreData

struct NoContentView<CoreEntity:NSManagedObject>: View {
    
    //Environment Variables
    @EnvironmentObject var appModel: AppModel
    @Environment(\.managedObjectContext) var moc
    
    var searchString:String = ""
    
    var body: some View {
        
        ContentUnavailableView(label: {
            Label("no results for \(searchString)", systemImage: "magnifyingglass")
        }, description: {
            Text("Check the spelling, try a new search, or create a new \(CoreEntity.title)")
        }, actions: {
            Button(action: createNewEntityFromSearchString, label: {
                Label("Create with: \(searchString)", systemImage: "plus")
            })
        })
    }
    
    /// Creates a new entity with the given search string an shoes the dialog to edit.
    func createNewEntityFromSearchString(){
        let newEntity = updaterType(create: CoreEntity.self, withValue: searchString, in: moc)
        appModel.updateEntity = newEntity
    }
}

#Preview {
    NoContentView()
}
