//
//  TopicList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData

//In iPad:
// total displayed songs & play and suffle buttons are in custom top view inside thelist
//Navigation title used

// In iPhone


struct TopicList: View {
    
    @Environment(\.managedObjectContext) var managedObjectContext
    @EnvironmentObject var updatter: EntitiesUpdatter
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)], animation: .default)
    var topics:FetchedResults<Theme>
    
    @State private var searchString = ""
 
    
    var body: some View {
        List{
            
            //Information View
            #if os(iOS)
            Text(subtitleString)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .listRowSeparator(.hidden)
            #endif
            
            //All Themes
            ForEach(topics){ theme in
                NavigationLink(value: theme){
                  RelationshipRow(coreEntity: theme)
                }.contextMenu{
                    EntityContextMenu(actionItem: .topic(theme))
                }
            }
        }
        .listStyle(.plain)
        .navigationTitle("Themes")
        #if os(iOS)
        .searchable(text: $searchString, placement: .navigationBarDrawer, prompt: "Find in Themes")
        //.navigationBarTitleDisplayMode(.inline)
        #else
        .navigationSubtitle(subtitleString)
        #endif
        
        .onChange(of: searchString, perform: updatePredicate)
        //.responsiveNavigationTitle("Themes", subtitle: subtitleString)
        
    }
    
    /// Shows the current items on screen.
    var subtitleString:String{
        let total = managedObjectContext.totalThemes
        let totalString = total.formatted(.number)
        if total == topics.count {
            return "Showing all \(totalString)"
        }else{
            return "Showing \(topics.count.formatted(.number)) out of \(totalString)"
        }
    }
    
    /// Returns the mixed Predicate or the base depending on the search string
    func updatePredicate(_ searchString:String){
        if searchString.isEmpty {
            topics.nsPredicate = NSPredicate(value: true)
        }else{
            let newPredicate = NSPredicate(format: "name CONTAINS[cd] %@", searchString)
            topics.nsPredicate = newPredicate
        }
    }
    
}


//MARK: - Preview
#Preview {
    
    let moc = PersistenceController.preview.container.viewContext
    
    return NavigationStack{
        TopicList()
            .environment(\.managedObjectContext, moc)
    }
    
}


