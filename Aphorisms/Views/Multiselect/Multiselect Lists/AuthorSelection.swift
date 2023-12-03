//
//  AuthorSelection.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/29/23.
//

import SwiftUI
import CoreData

//TODO:
//1 - Make sure that when no results are shown there is a message with the option to create the Author/Theme/tag

//2 - iOS view remove the left and right padding

//Swap order of Button and Selection Count

//3 - Make sure wrappable list is sorted so it does not change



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
