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
                    }
                }
                else{
                    Text("Select an item from the left")
                }
            }
            .navigationDestination(for: Theme.self){ topic in
                QuoteList(predicate: topic.quotePredicate, title: topic.unwrappedName)
                //QuoteList(myString: test.quotePredicate.description)
            }
            .navigationDestination(for: Author.self){ author in
                QuoteList(predicate: author.quotePredicate, title:author.unwrappedName)
                //QuoteList(myString: test.quotePredicate.description)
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
    }
}

//MARK: - Preview
struct StackView_Previews: PreviewProvider {
    static var previews: some View {
        StackView(selectedSideItem: .constant(.AllQuotes))
            .environment(\.managedObjectContext, previewContext)
    }
    
}
