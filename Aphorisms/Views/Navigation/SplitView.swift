//
//  ContentView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct SplitView: View {
    
    //Environment objects
    @Environment(\.modelContext) private var modelContext
    
    @State var selectedNavItem:NavItem? //= .AllQuotes
    @State private var columnVisibility = NavigationSplitViewVisibility.automatic
       
    var body: some View {
        
        NavigationSplitView(columnVisibility: $columnVisibility){
            SidebarView(currentSelection: $selectedNavItem)
                .navigationSplitViewColumnWidth(min: 150, ideal: 250, max: 450)
        } detail: {
            StackView(selectedSideItem: $selectedNavItem)
        }
        .onAppear {
            // Hot fix for error message on comand line.
            Task { @MainActor in
                try await Task.sleep(for: .seconds(0.05))
                selectedNavItem = .AllQuotes
            }
        }
#warning("Fix")
//        .toolbar{
//            if importer.isImportingQuotes {
//                ToolbarItem{
//                    ToolBarProgressStatusView(status: $importer.progressStatus)
//                }
//            }
//        }
        #if os(macOS)
        //.searchable(text: $updatter.searchString, placement: .toolbar, prompt: Text("Splitview.searchPrompt", comment: "prompt for the main searchbar"))
        
//        .searchScopes($updatter.scopeFilters){
//            ForEach(AphorismosScopes.allCases) { search in
//                Text(search.rawValue.capitalized)
//                    .tag(search)
//            }
//        }
        #endif
        
        //Show settings
//        .sheet(isPresented: $updatter.showSettings){
//            SettingsContainer()
////                .frame(minWidth: 500, idealWidth: 500, minHeight: 300, idealHeight: 300)
////                .environment(\.managedObjectContext, persistenceController.container.viewContext)
////                .environmentObject(updatter)
////                .environmentObject(importer)
//        }
        
        
        //Update
#warning("Fix")
//        .sheet(item: $updatter.updateEntity, onDismiss: onDismiss){ item in
//            item.showUpdateView()
//        }
//        .confirmationDialog("Delete data?", isPresented: $updatter.presentDeleteDialog, titleVisibility: .visible, presenting: updatter.deleteEntity) { item in
//            
//            
//            Button("ConfirmationDialog.Delete", role: .destructive, action: {
//                modelContext.delete(item.object)
//                _ = try? modelContext.saveIfNeeded()
//              
//            })
//                .keyboardShortcut(.defaultAction)
//            
//            // This button overrides the default Cancel button.
//            Button("ConfirmationDialog.Cancel", role: .cancel, action: {})
//        }message: { item in 
//            Text("Confirmation.delete.AreYourSure \(item.description)", comment: "Confirmation dialog message for deleting entities")
//        }
    }
    
    ///rollback unsaved changes
//    func onDismiss(){
//        modelContext.rollback()
//    }
}


// MARK: - Preview
#warning("Fix Preview")
//#Preview {
//    
//    let moc = PersistenceController.preview.container.viewContext
//    @State var importer = Importer(context:PersistenceController.preview.container.newBackgroundContext())
//    @State var updater = AppModel()
//    //@State var path:NavItem? = .AllQuotes
//    
//    return //WindowGroup{
//            SplitView()
//            //}
//            
//                .environment(\.managedObjectContext, moc)
//                .environmentObject(updater)
//                .environmentObject(importer)
//                
//}


