//
//  ThemeSelection.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/25/23.
//

import SwiftUI
import CoreData

struct ThemeSelection: View {
    
    /// All possible values for a Thewme
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)])
    var themes:FetchedResults<Theme>
    
    
    /// Binds from the parent view
    @Binding var selectedItems:Set<Theme>
    
    /// Binding for search field.
    @State private var searchText:String = ""
    
    
    
    var body: some View {
        HStack{
            VStack(alignment: .leading){
                Text("Themes")
                Text("\(selectedItems.count) selected")
                    .font(.subheadline)
            }
            Spacer()
            Button(action: {}, label: {Label.addNew})
        }
        Text("Searchbar")
        .padding(.horizontal)
        List{
            ForEach(themes){ topic in
                
                SelectionRow(selectedItems.contains(topic)
                             , content: {
                    Text(topic.unwrappedName)
                }, clickAction: {
                    selectedItems.contains(topic) ? selectedItems.remove(topic) : selectedItems.remove(topic)
                })
                
            }
        }
        .searchable(text: $searchText, placement: .sidebar)
    
    }
    
    
}

#Preview {
    NavigationStack{
        ThemeSelection(selectedItems: .constant(Set()))
            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
    }
   
}
