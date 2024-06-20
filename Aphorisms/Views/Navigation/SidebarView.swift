//
//  SidebarView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import SwiftData

struct SidebarView: View {
    
    @Binding var currentSelection:NavItem?
    @Environment(\.modelContext) private var modelContext
    //@Environment(\.countMOC) private var countContext
    @EnvironmentObject var updatter: AppModel
    //@EnvironmentObject var importer:Importer
    
    //@State private var refreshingID = UUID()
    
    @Query(sort:\Tag.name, order: .forward) var tags:[Tag]
    
    var body: some View {
        
        List(selection:$currentSelection){
            Section("Library"){
                
                //SidebarRow( NavItem.AllQuotes, totalF: Quote.totalElements(in: modelContext))
                #warning("Move count to the SideRow definition")
                SidebarRow( NavItem.AllQuotes, totalF: (try? modelContext.fetchCount(FetchDescriptor<Quote>())) ?? 0)
                
                SidebarRow( NavItem.Authors, totalF: (try? modelContext.fetchCount(FetchDescriptor<Author>())) ?? 0)
                
                SidebarRow( NavItem.Themes, totalF: (try? modelContext.fetchCount(FetchDescriptor<Theme>())) ?? 0)
                
                SidebarRow( NavItem.AllQuotes, totalF: (try? modelContext.fetchCount(FetchDescriptor<Quote>(predicate: #Predicate{$0.favorite == true}))) ?? 0)
                                
                #if os(iOS)
                SidebarRow( NavItem.Search, totalF: 0)
                #endif
                
            }
    
            Section("Tags (\(tags.count))"){
                ForEach(tags) { tag in
                    SidebarRow(from: tag)
                        .contextMenu{
                            EntityContextMenu(actionItem:.tag(tag))
                        }
                }
            }
            
        }
        .listStyle(.sidebar)
        .toolbar{
            ToolbarItem(placement: .primaryAction){
                #if os(macOS)
                SettingsLink(label: {Label.settings})
                #else
                Button(action:{ updatter.showSettings.toggle() }, label:{Label.settings})
                #endif
            }
        }
//        .onChange(of: importer.isImportingQuotes) { oldValue, newValue in
//            //TODO: Updaet and clean up
//            print(" onChange called for sidebar with: \(oldValue) - \(newValue)")
//            if !newValue{
//                tags.nsPredicate = NSPredicate(value: false)
//                viewContext.refreshAllObjects()
//                self.refreshingID = UUID()
//                tags.nsPredicate = NSPredicate(value: true)
//            }
//        }
    }
    
    
    /// Cusotm init to speed things up in Core Data
//    init(currentSelection: Binding<NavItem?>) {
//        self._currentSelection = currentSelection
//        let fr = Tag.fetchRequest()
//        fr.fetchBatchSize = 20
//        fr.propertiesToFetch = ["name", "totalQuotes"]
//        fr.sortDescriptors = [NSSortDescriptor(keyPath: \Tag.name, ascending: true)]
//        let request = FetchRequest(fetchRequest: fr, animation: .default)
//        self._tags = request
//    }
}


#warning("Fix preview")
//#Preview {
//    
//    let moc = PersistenceController.preview.container.viewContext
//   // let moc2 = PersistenceController.preview.container.viewContext
//    
//    return NavigationStack{
//                SidebarView(currentSelection: .constant(.AllQuotes))
//            .listStyle(.sidebar)
//            }
//            .environment(\.managedObjectContext, moc)
//            //.environment(\.countMOC, moc2)
//}
