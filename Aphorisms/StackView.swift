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
                    case .FilteredQuotes(let predicate):
                        QuoteList(predicate: predicate)
                        //QuoteList(myString:predicate.description)
                    case .Favorites:
                        QuoteList(predicate: NSPredicate(value: true))
                        //QuoteList(myString:"Favorite View")
                    default:
                        Text("Empty View of invalid case")
                    }
                }
                else{
                    Text("Select an item from the left")
                }
            }
            .navigationDestination(for: ThemeStruct.self){ test in
                QuoteList(predicate: test.quotePredicate)
                //QuoteList(myString: test.quotePredicate.description)
            }
            .navigationDestination(for: AuthorStruct.self){ test in
                QuoteList(predicate: test.quotePredicate)
                //QuoteList(myString: test.quotePredicate.description)
            }
            .navigationDestination(for: QuoteStruct.self){ quote in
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
