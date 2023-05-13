//
//  SidebarView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI


struct SidebarView: View {
    
    @Binding var currentSelection:NavItem?
    
    let testCases:[TagStruct] = (1..<100).map{TagStruct(name: "\($0)")}
    
    let testCases2:[TagStruct] = Array(Set(mockQuotes.map{$0.tags}.flatMap{$0}))
    
    var body: some View {
        
        List(selection:$currentSelection){
            Section("Library"){
                ForEach(NavItem.libraryCases){ item in
                    NavigationLink(value: item){
                        Label(item.title, systemImage: item.image)
                            .badge(item.totalItems)
                        
                    }
                }
            }
            #if os(macOS)
            .collapsible(false)
            #endif
    
            Section("Tags"){
                ForEach(testCases2){ tag in
                    NavigationLink(value: NavItem.FilteredQuotes(tag.quotePredicate)){
                        Label(tag.title, systemImage: tag.image)
                            .badge(tag.totalItems)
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
    }
}
