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
        .onReceive(NotificationCenter.default.publisher(for: ModelContext.didSave)) { noti in
            print("😀 \(#function) didSave from ModelContext")
        }
//        .onReceive(NotificationCenter.default.publisher(for: .NSManagedObjectContextDidSave)){ noti in
//            print("😀 \(#function) didSave from Core Data")
//        }
    }
}


#Preview {
    SidebarRow(item:NavItem.AllQuotes)
        .padding()
        .frame(width: 300)
        //.border(.blue)
}
