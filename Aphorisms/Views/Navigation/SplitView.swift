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
    @Environment(\.managedObjectContext) var context:NSManagedObjectContext
    
    @State var selection:NavItem? //= .AllQuotes
    @State private var columnVisibility = NavigationSplitViewVisibility.automatic
    
    var body: some View {
        
        NavigationSplitView(columnVisibility: $columnVisibility){
            SidebarView(currentSelection: $selection) 
                .navigationSplitViewColumnWidth(min: 150, ideal: 250, max: 450)
        } detail: {
            StackView(selectedSideItem: $selection)
        }
        
        .toolbar{
            if importer.isImportingQuotes {
                ToolbarItem{
                    ToolBarProgressStatusView(status: $importer.progressStatus)
                    //StatusProgressView(status: $importer.progressStatus)
                     //   .progressViewStyle(.toolBar(importer.progressStatus.isDetermined))
                        //.progressViewStyle(ToolbarProgressStyle(importer.progressStatus.isDetermined))
                        //.frame(width: 400)
                }
            
                
               
            }
        }
        #if os(macOS)
        .searchable(text: $updatter.searchString, placement: .toolbar, prompt: Text("Splitview.searchPrompt", comment: "prompt for the main searchbar"))
        
        .searchScopes($updatter.scopeFilters){
            ForEach(AphorismosScopes.allCases) { search in
                Text(search.rawValue.capitalized)
                    .tag(search)
            }
        }
        #endif
        
        //Update
        .sheet(item: $updatter.updateEntity, onDismiss: onDismiss){ item in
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
        }
        .confirmationDialog("Delete data?", isPresented: $updatter.presentDialog, titleVisibility: .visible, presenting: updatter.deleteEntity) { item in
            
            
            Button("ConfirmationDialog.Delete", role: .destructive, action: {
                context.delete(item.object)
                _ = try? context.saveIfNeeded()
              
            })
                .keyboardShortcut(.defaultAction)
            
            // This button overrides the default Cancel button.
            Button("ConfirmationDialog.Cancel", role: .cancel, action: {})
        }message: { item in 
            Text("Confirmation.delete.AreYourSure \(item.description)", comment: "Confirmation dialog message for deleting entities")
        }
    }
    
    ///rollback unsaved changes
    func onDismiss(){
        context.rollback()
    }
}


// MARK: - Preview
#Preview {
    
    let moc = PersistenceController.preview.container.viewContext
    @StateObject var importer = Importer(context:PersistenceController.preview.container.newBackgroundContext())
    @StateObject var updater = EntitiesUpdatter()
    //@State var path:NavItem? = .AllQuotes
    
    return //WindowGroup{
            SplitView()
            //}
            
                .environment(\.managedObjectContext, moc)
                .environmentObject(updater)
                .environmentObject(importer)
                
}


