//
//  QuoteList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import SwiftData

struct QuoteList: View {
    
    /// Environment Variables
    @Environment(\.modelContext) private var modelContext

    //@Query(sort:\Quote.quoteText, order:.forward)
    @Query var quotes:[Quote]
    
    @State private var searchString = ""
    
    @AppStorage("showMetadata") var showMetadata: Bool = true
    
    var title:String = String(localized: "QuoteList.Title", comment: "Title for the Quote List view")
    private var searchPrompt:String = String(localized:"QuoteList.searchPrompt",comment: "prompto for the search bar in the Quote list")
    
    //private var basePredicate :NSPredicate = NSPredicate(value: true)
    
    var body: some View {
        List{
            
            //Information View
            #if os(iOS)
            Text(Quote.countOfTotal(in: moc, entityList: quotes, preFiltered: basePredicate))
                .font(.subheadline)
                .foregroundColor(.secondary)
                .listRowSeparator(.hidden)
            #endif
            
            //All Quotes
            ForEach(quotes){ item in
                
                ZStack{
                    NavigationLink("", value: item)
                        .opacity(0.0)
                        .buttonStyle(PlainButtonStyle())
                    
                    VStack{
                        QuoteAuthorLabel(quote: item)
                            .frame(maxWidth: .infinity)
                    }
                    .padding()
                }
                .contextMenu{ QuoteActions(quote: item) }
                .listRowSeparator(.hidden)
                Divider()
            }
        }
        .listStyle(.plain)
        .navigationTitle(title)
        #if os(iOS)
        .searchable(text: $searchString, placement: .navigationBarDrawer, prompt: searchPrompt)
        //.navigationBarTitleDisplayMode(.inline)
        #else
        .navigationSubtitle("Showing \(quotes.count) quotes")  //(Quote.countOfTotal(in: modelContext, entityList: quotes, preFiltered: basePredicate))
        #endif
        //.searchable(text: $searchText, prompt: "Search for Quotes")
        .onChange(of: searchString){
            updatePredicate()
        }
        .navigationDestination(for: Quote.self){ quote in
            QuoteView(quote: quote)
        }
    }
}

//Actions and inits
extension QuoteList{
    
    /// initiates the view based on a SwifdtData predicate.
    init(predicate: Predicate<Quote>, title:String = "Quotes"){
        _quotes = Query(filter: predicate, animation: .default)
        self.title = title
    }
    
    /// initiates the view based on a SwifdtData FetchedDescriptor.
    init(fetchDescriptor: FetchDescriptor<Quote>){
        _quotes = Query(fetchDescriptor, animation: .default)
    }
    
    
    /// Returns the mixed Predicate or the base depending on the search string
    func updatePredicate(){
#warning("Implement")
//        if searchString.isEmpty {
//            quotes.nsPredicate = basePredicate
//        }else{
//            let newPredicate = NSPredicate(format: "quoteText CONTAINS[cd] %@", searchString)
//            quotes.nsPredicate = NSCompoundPredicate(type: .and, subpredicates: [basePredicate, newPredicate])
//        }
    }
}

#warning("Fix preview")
//#Preview{
//    
//    let moc = PersistenceController.preview.container.viewContext
//    return QuoteList()
//            .environment(\.managedObjectContext, moc)
//            //.frame(width: 600, height: 500)
//    
//}
