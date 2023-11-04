//
//  ThemeSelection.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/25/23.
//

import SwiftUI
import CoreData

struct ThemeSelection: View {
    
    /// Binds from the parent view
    @Binding var selectedItems:Set<Theme>
    
    /// config to prevent searchfiel from hiding results
    @State private var config = SelectionListConfig{
        NSPredicate(format: "name BEGINSWITH[cd] %@", $0)
    }
    
    var body: some View {

        SelectableList(config.predicate, selection: $selectedItems) {
            HStack{
                Text("\(selectedItems.count) themes selected")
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
    NavigationStack{
        ThemeSelection(selectedItems: .constant(Set()))
            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
    }
}

