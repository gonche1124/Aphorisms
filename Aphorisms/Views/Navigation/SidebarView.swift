//
//  SidebarView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData

//VStack(alignment: .leading){
//    HStack{
//        Image(systemName: NavItem.AllQuotes.image)
//            .resizable()
//            .scaledToFit()
//            .bold()
//            .frame(width: 20, height: 20)
//            .padding(7)
//            .background(.red, in: Circle())
//        Spacer()
//        Text("\(34)")
//            .fontWeight(.heavy)
//            .font(.system(size: 24))
//            
//    }
//    Text(NavItem.AllQuotes.title)
//        .bold()
//}
//.padding()
//.background(Color.teal, in: RoundedRectangle(cornerRadius: 8))




struct SidebarView: View {
    
    @Binding var currentSelection:NavItem?
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.countMOC) private var countContext
    @EnvironmentObject var updatter: EntitiesUpdatter
    
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)])
    var tags:FetchedResults<Tag>
    
   // @State private var isNewTagPresented = false
    
    

    
    var body: some View {
        
        List(selection:$currentSelection){
            Section("Library"){
                
                NavigationLink(value:NavItem.AllQuotes){
                    Label(iten: .AllQuotes)
                        .badge(countContext.totalQuotes)
                }
                
                NavigationLink(value:NavItem.Authors){
                    Label(iten: .Authors)
                        .badge(countContext.totalAuthors)
                }
                
                NavigationLink(value:NavItem.Themes){
                    Label(iten: .Themes)
                        .badge(countContext.totalThemes)
                }
                
                NavigationLink(value:NavItem.Favorites){
                    Label(iten: .Favorites)
                        .badge(countContext.totalFavorites)
                }
                
            }
            #if os(macOS)
            .collapsible(false)
            #endif
    
            Section("Tags"){
                ForEach(tags) { tag in
                    NavigationLink(value: NavItem.tag(tag)){
                        Label(tag.unwrappedNameHashtag, systemImage: "tag")
                            .badge(Int(tag.totalQuotes))
                    }
                    .contextMenu{
                        EntityContextMenu(actionItem:.tag(tag))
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
                #if os(macOS)
                //SettingsLink(label: {Label.settings})
                #else
                Button(action:{print("TODO")}, label:{Label.settings})
                #endif
            }
        }
    }
}


#Preview {
    
    let moc = PersistenceController.preview.container.viewContext
    let moc2 = PersistenceController.preview.container.viewContext
    
    return NavigationStack{
                SidebarView(currentSelection: .constant(.AllQuotes))
            .listStyle(.sidebar)
            }
            .environment(\.managedObjectContext, moc)
            .environment(\.countMOC, moc2)
}
