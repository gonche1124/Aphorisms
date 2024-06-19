//
//  SidebarRow.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/12/23.
//

import SwiftUI

struct SidebarRow: View {
    
    var title:String
    var symbolName:String
    var total:Int
    var value:any Hashable
    
    var body: some View{
        NavigationLink(value:value){
            Label(title, systemImage: symbolName)
                .badge(total)
        }
    }
}

extension SidebarRow{
    
    init(_ with:NavItem,  totalF:Int){
        self.title = with.title
        self.symbolName = with.image
        self.total = totalF
        self.value = with
    }
    
    init(from tag:Tag){
        self.title = tag.unwrappedNameHashtag
        self.symbolName = "tag.fill"
        self.total = 22//Int(tag.totalQuotes)
        self.value = NavItem.tag(tag)
    }
}

#Preview {
    SidebarRow(NavItem.AllQuotes, totalF: 40)
        .padding()
        .frame(width: 300)
        //.border(.blue)
}
