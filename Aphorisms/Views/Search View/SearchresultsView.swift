//
//  SearchresultsView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/12/23.
//

import SwiftUI
import SwiftData




struct SearchresultsView: View {
    
    @EnvironmentObject var appModel: AppModel
    
    //@State private var scopeFilters:searchTypes = .Top
    
//    let width:CGFloat =
//    let height:CGFloat = 

    var body: some View {
        Group{
            if appModel.searchString.isEmpty {
                Text("Begin searching")
            }else{

                switch appModel.scopeFilters {
                case .Authors:
                    ScopeResults(appModel.searchString){ (author:Author) in
                        NavigationLink(value:author){
                            CardResult(from: author)
                        }
                    }
                case .Themes:
                    ScopeResults(appModel.searchString){ (topic:Theme) in
                        NavigationLink(value:topic){
                            CardResult(from: topic)
                        }
                    }
                case .Tags:
                    ScopeResults(appModel.searchString){ (tag:Tag) in
                        NavigationLink(value:tag){
                            CardResult(from: tag)
                            //CardResult(title: tag.unwrappedName, total: tag.total)
                        }
                    }
                case .Quotes:
                    ScopeResults(appModel.searchString){ (quote:Quote) in
                        NavigationLink(value:quote){
                            CardResult(from: quote)
                        }
                    }
              
                case .Top:
                    EmptyView()
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
        .padding()
        #if os(iOS)
        .searchable(text: $appModel.searchString)
        .searchScopes($appModel.scopeFilters){
            ForEach(AphorismosScopes.allCases) { search in
                Text(search.rawValue.capitalized)
            }
        }
        #endif
    }
}



#Preview {
    
    @State var updatter:AppModel = AppModel()
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Quote.self, configurations: config)
    
    NavigationStack{
            SearchresultsView()
            .searchable(text: $updatter.searchString)
            .searchScopes($updatter.scopeFilters){
                ForEach(AphorismosScopes.allCases) { search in
                    Text(search.rawValue.capitalized)
                }
            }
        }
        .frame(width: 600, height: 500)
        .modelContainer(container)
        .environmentObject(updatter)
}


