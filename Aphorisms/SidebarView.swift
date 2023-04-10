//
//  SidebarView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI


//REFACTOR
enum NavItem:Hashable {
    case AllQuotes, Favorites, Authors, Themes, Tags
}
//REFACTOR


struct SidebarView: View {
    var body: some View {
        
        List{
            Section("Library"){
                Text("Library")
                Text("Authors")
                Text("Themes")
                Text("Favorites")
            }
            Section("Tags"){
                ForEach(1..<35){ num in
                    Text("Tags: \(num)")
                }
            }
        }
        
    }
}


struct SidebarView_Previews: PreviewProvider {
    static var previews: some View {
        SidebarView()
    }
}
