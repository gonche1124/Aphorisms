//
//  ContentView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData





struct SplitView: View {
    
    @EnvironmentObject var importer: Importer

    
    @State var selection:NavItem? //= .AllQuotes
    
    @State private var columnVisibility = NavigationSplitViewVisibility.automatic
    
    //@State private var showingPopover = false
    @EnvironmentObject var updatter: EntitiesUpdatter
    
    var body: some View {
        
        NavigationSplitView(columnVisibility: $columnVisibility){
            SidebarView(currentSelection: $selection)
        } detail: {
            StackView(selectedSideItem: $selection)
        }
        .toolbar{
            if importer.isImportingQuotes {
                Text("Is Importing")
            }
        }
        
        //Edit entoties
        .sheet(item: $updatter.updateTag, onDismiss: {print("bye")}, content: { tag in
            EntityEditor(entity:tag)
        })
        .sheet(item: $updatter.updateAuthor, onDismiss: {print("bye")}, content: { author in
            EntityEditor(entity:author)
        })
        .sheet(item: $updatter.updateTheme, onDismiss: {print("bye")}, content: { topic in
            EntityEditor(entity:topic)
        })
        

    }

}


// MARK: - Preview
#Preview {
    
    let moc = PersistenceController.preview.container.viewContext
    return
            SplitView(selection: .AllQuotes)
                .environment(\.managedObjectContext, moc)
}


