//
//  SearchresultsView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/12/23.
//

import SwiftUI

enum searchTypes: String,CaseIterable, Identifiable{
    case Top, Quotes, Authors, Tags, Themes
    var id: Self { self }
}

struct SearchresultsView: View {
    
    @EnvironmentObject var updatter: EntitiesUpdatter
    
    @State private var scopeFilters:searchTypes = .Top
    

    var body: some View {
        
        if updatter.searchString.isEmpty {
            Text("Begin searching")
        }else{
            Picker("on",selection: $scopeFilters){
                ForEach(searchTypes.allCases) { search in
                    Text(search.rawValue.capitalized)
                }
            }
            .pickerStyle(.segmented)
            
            ScrollView {
                VStack(alignment: .leading, spacing:0){
                    
                    Text("Quotes")
                        .font(.title2)
                    SearchResultsContainer(searchingQuote: updatter.searchString){ quote in
                        CardResult(title: quote.unwrappedQuoteText)
                    }
                    .padding(.bottom)
                    
                    Text("Authors")
                        .font(.title2)
                    SearchResultsContainer(searchingAuthor: updatter.searchString){ item in
                        CardResult(title: item.unwrappedName)
                    }
                    .padding(.bottom)
                    
                    
                    Text("Themes")
                        .font(.title2)
                    SearchResultsContainer(searchingThemes: updatter.searchString){ topic in
                        CardResult(title: topic.unwrappedName)
                    }
                    .padding(.bottom)
                    
                    
                    Text("Tags")
                        .font(.title2)
                    SearchResultsContainer(searchingTag: updatter.searchString){ tag in
                        CardResult(title: tag.unwrappedName)
                    }
                    
                    Spacer()
                }
                .padding()
            }
        }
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


