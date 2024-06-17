//
//  StackView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct StackView: View {
    
    @EnvironmentObject var updatter: AppModel
    
    @Binding var selectedSideItem:NavItem?
    //@State private var testingPath = NavigationPath()
    
    //knows if the user is searching
    @Environment(\.isSearching) var isSearching:Bool
    
    var body: some View {
        NavigationStack(path:$updatter.navPath){
            Group{
                if let selection = selectedSideItem{
                    switch selection {
                    case .AllQuotes:
                        QuoteList(NSPredicate(value: true), title: "aa")
                    case .Authors:
                        AuthorList()
                    case .Themes:
                        TopicList()
                    case .tag(let tag):
                        QuoteList(tag.quotePredicate, title: tag.unwrappedName)
                    case .FilteredQuotes(let predicate):
                        QuoteList(predicate)
                    case .Favorites:
                        QuoteList(NSPredicate(format: "favorite == true"))
                    case .Search:
                        SearchresultsView()
                    case .Tags:
                        Text("Tags view")
                    }
                    
                }
                else{
                    Text("Select an item from the left")
                }
            }
//            .navigationDestination(for: Theme.self){ topic in
//                QuoteList(topic.quotePredicate, title: topic.unwrappedName)
//            }
//            .navigationDestination(for: Author.self){ author in
//                QuoteList(author.quotePredicate, title:author.unwrappedName)
//            }
//            .navigationDestination(for: Quote.self){ quote in
//                QuoteView(quote: quote)
//            }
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
#warning("Fix preview")
//#Preview {
//    @State var path:NavItem? = .AllQuotes
//    let moc = PersistenceController.preview.container.viewContext
//    
//    return StackView(selectedSideItem: $path)
//                .environment(\.managedObjectContext, moc)
//}

