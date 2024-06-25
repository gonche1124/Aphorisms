//
//  AuthorList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import SwiftData

//TODO:
//1 - When searching authors and nothing is found, hide the count label and show a no-resulst view


struct AuthorList: View {
    
    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \Author.name, order:.forward)
    var authors:[Author]
    
    @State private var searchString = ""

    private var title:String = String(localized:"AuthorList.Title")
    private var searchPrompt:String = String(localized:"AuthorList.searchPrompt")
    
    var body: some View {
        List{
            
            //Information View
            #if os(iOS)
            Text(Author.countOfTotal(in: moc, entityList: authors))
                .font(.subheadline)
                .foregroundColor(.secondary)
                .listRowSeparator(.hidden)
            #endif
            
            //All Authors
            ForEach(filteredAuthors){ author in
                NavigationLink(value: author){
                    AuthorRow(for: author)
                        .contextMenu{
                            EntityContextMenu(actionItem: .author(author))
                        }
                }
            }
        }
        //.listStyle(.bordered)
        //.listStyle(.plain)
        .navigationTitle(title)
        #if os(iOS)
        .searchable(text: $searchString, placement: .navigationBarDrawer, prompt: searchPrompt)
        #else
        
        .navigationSubtitle(subtitle)
        .searchable(text: $searchString, placement: .toolbar, prompt: searchPrompt)
        #endif
        .overlay{
            //Empty results
            if authors.isEmpty {
                NoContentView<Author>(searchString: searchString)
            }
        }
        .navigationDestination(for: Author.self){ author in
            QuoteList(predicate:author.quotesPredicate, title:author.name)
        }
    }
    
    /// Filtrerd list based on string.
    var filteredAuthors:[Author] {
        guard !searchString.isEmpty else { return authors}
        return authors.filter{$0.unwrappedFuzzy.localizedStandardContains(searchString)}
    }
    
    /// Displays the total number of authors shown on screen.
    var subtitle:String{
        #warning("Rethink in a more efficient way")
        if authors.count == 0 {
            return ""
        }
        
        if authors.count == filteredAuthors.count {
            return "Showing all \(authors.count) authors"
        } else {
            return "Showing \(filteredAuthors.count) out of the \(authors.count) authors"
        }
    }
}

//MARK: -
private struct AuthorRow:View{
    
    var author:Author
    
    var body:some View{
        LabeledContent{
            Text((author.totalQuotes).formatted(.number))
        } label:{
            Text(author.name)
            Text(author.themeList.map{$0.name}.formatted(.listWrapped2(5)))
        }
    }
    
    init(for author: Author) {
        self.author = author
    }
}

//MARK: - Preview
#Preview(traits: .sampleData){
    NavigationStack{
        AuthorList()
    }
    
}
