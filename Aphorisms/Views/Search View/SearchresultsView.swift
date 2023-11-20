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
    
//    let width:CGFloat =
//    let height:CGFloat = 

    var body: some View {
        Group{
            if updatter.searchString.isEmpty {
                Text("Begin searching")
            }else{

                switch updatter.scopeFilters {
                case .Authors:
                    
                    ScopeResults(updatter.searchString){ (author:Author) in
                        NavigationLink(value:author){
                            CardResult(title: author.unwrappedName, total: author.total)
                        }
                    }

                case .Themes:
                    ScopeResults(updatter.searchString){ (topic:Theme) in
                        NavigationLink(value:topic){
                            CardResult(title: topic.unwrappedName, total: topic.total)
                        }
                    }
                case .Tags:
                    ScopeResults(updatter.searchString){ (tag:Tag) in
                        NavigationLink(value:tag){
                            CardResult(title: tag.unwrappedName, total: tag.total)
                        }
                    }
                case .Quotes:
                    ScopeResults(updatter.searchString){ (quote:Quote) in
                        NavigationLink(value:quote){
                            CardResult(title: quote.unwrappedQuoteText)
                        }
                    }
              
                case .Top:
                    EmptyView()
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
    
    return NavigationStack{
            SearchresultsView()
            .searchable(text: $updatter.searchString)
            .searchScopes($updatter.scopeFilters){
                ForEach(AphorismosScopes.allCases) { search in
                    Text(search.rawValue.capitalized)
                }
            }
        }
        .frame(width: 500, height: 500)
       
        .environment(\.managedObjectContext, moc)
        .environmentObject(updatter)
}


