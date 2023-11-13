//
//  StackView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct StackView: View {
    
    @Binding var selectedSideItem:NavItem?
    @State private var testingPath = NavigationPath()
    
    //knows if the user is searching
    @Environment(\.isSearching) var isSearching:Bool
    
    var body: some View {
        NavigationStack(path:$testingPath){
            Group{
                if let selection = selectedSideItem{
                    switch selection {
                    case .AllQuotes:
                        QuoteList(predicate: NSPredicate(value: true))
                    case .Authors:
                        AuthorList()
                    case .Themes:
                        TopicList()
                    case .tag(let tag):
                        QuoteList(predicate: tag.quotePredicate, title: tag.unwrappedName)
                    case .FilteredQuotes(let predicate):
                        QuoteList(predicate: predicate)
                    case .Favorites:
                        QuoteList(predicate: NSPredicate(format: "favorite == true"))
                    case .Search:
                        SearchresultsView()
                    }
                }
                else{
                    Text("Select an item from the left")
                }
            }
            .navigationDestination(for: Theme.self){ topic in
                QuoteList(predicate: topic.quotePredicate, title: topic.unwrappedName)
            }
            .navigationDestination(for: Author.self){ author in
                QuoteList(predicate: author.quotePredicate, title:author.unwrappedName)
            }
            .navigationDestination(for: Quote.self){ quote in
                QuoteView(quote: quote)
            }
        }
        .toolbar{
            ToolbarItem(placement: .primaryAction){
                AddToolBarButton()
            }
            
        }
        #if os(macOS)
        .onChange(of: isSearching){
            if isSearching{
                selectedSideItem = .Search
            }
        }
        #endif
    }
}

//MARK: - Preview
#Preview {
    @State var path:NavItem? = .AllQuotes
    let moc = PersistenceController.preview.container.viewContext
    
    return StackView(selectedSideItem: $path)
                .environment(\.managedObjectContext, moc)
}

