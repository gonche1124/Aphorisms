//
//  ContentView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData

struct SplitView: View {
    
    //Environment objects
    @EnvironmentObject var importer: Importer
    @EnvironmentObject var updatter: EntitiesUpdatter
    
    @State var selection:NavItem? //= .AllQuotes
    @State private var columnVisibility = NavigationSplitViewVisibility.automatic
        
    var body: some View {
        
        NavigationSplitView(columnVisibility: $columnVisibility){
            SidebarView(currentSelection: $selection)
        } detail: {
            StackView(selectedSideItem: $selection)
        }
        .toolbar{
            if importer.isImportingQuotes {
                StatusProgressView(status: $importer.progressStatus)
                    .progressViewStyle(ToolbarProgressStyle(importer.progressStatus.isDetermined))
            }
        }
        .sheet(item: $updatter.updateEntity, onDismiss: {print("dismissed bye")}, content: { item in
            switch item{
            case let .author(author):
                EntityEditor(entity: author)
            case let .quote(quote):
                ModifyQuote(quote)
            case let .tag(tag):
                EntityEditor(entity: tag)
            case let .topic(topic):
                EntityEditor(entity: topic)
            }
        })
        .confirmationDialog("Delete data?", isPresented: $updatter.test, titleVisibility: .visible) {
            
            Button("Yes, delete it all", role: .destructive, action: {})
                .keyboardShortcut(.defaultAction)
            
            // This is an additional action made available to users.
               Button("Delete but keep my settings", action: {})
            
            // This button overrides the default Cancel button.
            Button("I changed my mind", role: .cancel, action: {})
        }message: {
            Text("Proceed with caution! This action is permanent and cannot be reverted.")
        }
      
    }
}


// MARK: - Preview
#Preview {
    
    let moc = PersistenceController.preview.container
    @StateObject var importer = Importer(context:moc.newBackgroundContext())
    @StateObject var updater = EntitiesUpdatter()
    
    return
            SplitView(selection: .AllQuotes)
        .environment(\.managedObjectContext, moc.viewContext)
                .environmentObject(updater)
                .environmentObject(importer)
                
}


