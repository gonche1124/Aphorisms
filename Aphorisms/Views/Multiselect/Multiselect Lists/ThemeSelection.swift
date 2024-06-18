//
//  ThemeSelection.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/25/23.
//

import SwiftUI

struct ThemeSelection: View {
    
    /// Binds from the parent view
    @Binding var selectedItems:Set<Theme>
    
    /// config to prevent searchfiel from hiding results
    @State private var config = SelectionListConfig{
        NSPredicate(format: "name BEGINSWITH[cd] %@", $0)
    }
    
    var body: some View {

        SelectableList(config, selection: $selectedItems) {
            Text("\(selectedItems.count) themes selected")
                .font(.subheadline)
                .foregroundStyle(Color.secondary)
        }
        .searchable(text: $config.searchText, placement: .sidebar, prompt: "filter theme")
        .navigationTitle("Select Themes")
    }
}

#warning("to impement")
//#Preview {
//    NavigationStack{
//        ThemeSelection(selectedItems: .constant(Set()))
//            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
//    }
//}

