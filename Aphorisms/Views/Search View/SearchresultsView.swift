//
//  SearchresultsView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/12/23.
//

import SwiftUI

enum AphorismosScopes: String,CaseIterable, Identifiable, Hashable{
    case Top, Quotes, Authors, Tags, Themes
    var id: Self { self }
    
    
}

struct SearchresultsView: View {
    
    @EnvironmentObject var updatter: EntitiesUpdatter
    
    //@State private var scopeFilters:searchTypes = .Top
    

    var body: some View {
        Group{
            if updatter.searchString.isEmpty {
                Text("Begin searching")
            }else{

                switch updatter.scopeFilters {
                case .Authors:
                    ScopeResults(forAuthor: updatter.searchString){ author in
                        NavigationLink(value:author){
                            CardResult(title: author.unwrappedName)
                        }
                    }

                case .Themes:
                    ScopeResults(forTheme: updatter.searchString){ topic in
                        NavigationLink(value:topic){
                            CardResult(title: topic.unwrappedName)
                        }
                    }
                case .Tags:
                    ScopeResults(forTag: updatter.searchString){ tag in
                        NavigationLink(value:tag){
                            CardResult(title: tag.unwrappedName)
                        }
                    }
                case .Quotes:
                    ScopeResults(forQuote: updatter.searchString){ quote in
                        NavigationLink(value:quote){
                            CardResult(title: quote.unwrappedQuoteText)
                        }
                    }
              
                case .Top:
                    EmptyView()
//                    ScopeResults(Author.self, searching: updatter.searchString){ author in
//                        NavigationLink(value:author){
//                            CardResult(title: author.unwrappedName)
//                        }
//                    }
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
        #if os(iOS)
        .searchable(text: $updatter.searchString)
        .searchScopes($updatter.scopeFilters){
            ForEach(AphorismosScopes.allCases) { search in
                Text(search.rawValue.capitalized)
            }
        }
        #endif
    }
}



#Preview {
    
    @StateObject var updatter:EntitiesUpdatter = EntitiesUpdatter()
    let moc = PersistenceController.preview.container.viewContext
    
    return SearchresultsView()
        .frame(width: 300, height: 300)
        .environment(\.managedObjectContext, moc)
        .environmentObject(updatter)
}


