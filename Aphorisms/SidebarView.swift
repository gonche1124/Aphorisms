//
//  SidebarView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData


struct SidebarView: View {
    
    @Binding var currentSelection:NavItem?
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)])
    var tags:FetchedResults<Tag>
    
    var body: some View {
        
        List(selection:$currentSelection){
            Section("Library"){
                ForEach(NavItem.libraryCases){ item in
                    NavigationLink(value: item){
                        Label(item.title, systemImage: item.image)
                            .badge(viewContext.totalObjects(entity: item.entity)) //TODO: Change to get in predicate or something else?
                        
                    }
                }
            }
            #if os(macOS)
            .collapsible(false)
            #endif
    
            Section("Tags"){
                ForEach(tags) { tag in
                    NavigationLink(value: NavItem.FilteredQuotes(tag.quotePredicate)){
                        Label(tag.unwrappedName, systemImage: "tag")
                            .badge(Int(tag.totalQuotes))
                    }
                }
            }
            #if os(macOS)
            .collapsible(false)
            #endif
        }
        
        
        #if os(iOS)
        .listStyle(.insetGrouped)
        #endif
        .toolbar{
            ToolbarItem(placement: .primaryAction){
                Button(action: {}, label: {
                    Label("New Tag", systemImage: "tag.fill")
                })
            }
        }
        
    }
}


struct SidebarView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack{
            SidebarView(currentSelection: .constant(.AllQuotes))
        }
        .environment(\.managedObjectContext, previewContext)
    }
}
