//
//  TagSelection.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/29/23.
//

import SwiftUI
import CoreData

struct TagSelection: View {
    /// Binds from the parent view
    @Binding var selectedItems:Set<Tag>
    
    /// config to prevent searchfiel from hiding results
    @State private var config = SelectionListConfig{
        NSPredicate(format: "name BEGINSWITH[cd] %@", $0)
    }
    
    var body: some View {

        SelectableList(config.predicate, selection: $selectedItems) {
            HStack{
                Text("\(selectedItems.count) tags selected")
                    .font(.subheadline)
                    .foregroundStyle(Color.secondary)
                Spacer()
                Button(action: {
                    print("to implement")
                }, label: {
                    Label.addNew
                })
                .buttonStyle(BorderlessButtonStyle())
            }
            .padding(.horizontal)
        }
        .listStyle(.sidebar)
        .searchable(text: $config.searchText, placement: .sidebar, prompt: "search theme")
        .navigationTitle("Select Themess")
    }
}

#Preview {
    @State var tags = Set<Tag>()
    return NavigationStack{
        TagSelection(selectedItems: $tags)
            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
    }
}
