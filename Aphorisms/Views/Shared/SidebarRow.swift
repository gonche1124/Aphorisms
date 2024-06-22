//
//  SidebarRow.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/12/23.
//

import SwiftUI
import SwiftData

struct SidebarRow: View {
    
    @Environment(\.modelContext) var context
    
    var item:NavItem
    
    var body: some View{
        NavigationLink(value:item){
            Label(item.title, systemImage: item.image)
                .badge(context.count(item))
        }
    }
}


#Preview {
    SidebarRow(item:NavItem.AllQuotes)
        .padding()
        .frame(width: 300)
        //.border(.blue)
}
