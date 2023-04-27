//
//  SidebarView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI


struct SidebarView: View {
    
    @Binding var currentSelection:NavItem?
    
    let testCases:[Tag] = (1..<100).map{Tag(name: "\($0)")}
    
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
            Section("Tags"){
                ForEach(testCases){ tag in
                    NavigationLink(value: NavItem.FilteredQuotes(tag.quotePredicate)){
                        Label("Tag numver"+tag.title, systemImage: tag.image)
                            .badge(tag.totalItems)
                    }
                }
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
