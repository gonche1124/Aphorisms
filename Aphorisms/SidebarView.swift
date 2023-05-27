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
    
    @State private var isNewTagPresented = false
    @State private var showTagView: EntityEditor<Tag>.editorType?
    
    var body: some View {
        
        List(selection:$currentSelection){
            Section("Library"){
                ForEach(NavItem.libraryCases){ item in
                    NavigationLink(value: item){
                        Label(item.title, systemImage: item.image)
                            .badge(viewContext.totalObjects(entity: item.entity))
                        //TODO: Change to get in predicate or something else?
                        
                    }
                }
            }
            #if os(macOS)
            .collapsible(false)
            #endif
    
            Section("Tags"){
                ForEach(tags) { tag in
                    NavigationLink(value: NavItem.tag(tag)){
                        Label(tag.unwrappedName, systemImage: "tag")
                            .badge(Int(tag.totalQuotes))
                    }
                    .contextMenu{
                        Button(action: { showTagView = .update(tag)}, label: { Label.editLabel })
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
                Button(action: addNewTag, label: { Label.newTag })
            }
        }
        .sheet(item: $showTagView){ detail in
            switch detail{
                case .new:
                    EntityEditor()
                case .update(let currentTag):
                    EntityEditor(tag: currentTag)
            }
        }
//        .alert("New Update", isPresented:$isNewTagPresented, actions: {
//            TextField("Username", text: $testing)
//            SecureField("Password", text: $testing)
//            Button("Login", action: {}).disabled(testing.isEmpty)
//            Button("Cancel", role: .cancel, action: {})
//        }, message: {
//            Text("Please enter your username and password.")
//        })
    }
    
    /// Shows the New tag View
    func addNewTag(){
        showTagView = .new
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
