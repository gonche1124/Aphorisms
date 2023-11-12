//
//  AuthorSelection.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/29/23.
//

import SwiftUI
import CoreData

struct AuthorSelection: View {
    /// Binds from the parent view
    @Binding var selectedAuthor:Author?
    
    // Custom helper to convert author into
    var authorProxySet : Binding<Set<Author>> {
        Binding (
            get: {
                guard let author = selectedAuthor else {
                    return Set<Author>()
                }
                return Set(arrayLiteral: author)
            }
            ,set : { newValue in
                selectedAuthor = newValue.first
            }
        )
    }
    
    /// config to prevent searchfiel from hiding results
    @State private var config = SelectionListConfig{
        NSPredicate(format: "name BEGINSWITH[cd] %@", $0)
    }
    
    var body: some View {
        SelectableList(config.predicate, selection: authorProxySet) {
            HStack{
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
        .searchable(text: $config.searchText, placement: .sidebar, prompt: "filter author")
        .navigationTitle("Select Author")
    }
}

#Preview {
    @State var qq = PersistenceController.previewQuotes.first!
    return NavigationStack{
        AuthorSelection(selectedAuthor: $qq.author)
            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
    }
}
