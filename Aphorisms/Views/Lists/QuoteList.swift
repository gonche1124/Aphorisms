//
//  QuoteList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData

struct QuoteList: View {
    
    /// Environment Variables
    @Environment(\.managedObjectContext) var managedObjectContext
    
    // env objects
    @EnvironmentObject var updatter: EntitiesUpdatter

    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.quoteText)], animation: .default)
    var quotes:FetchedResults<Quote>
    
    @State private var searchText = ""
    
    
    @AppStorage("showMetadata") var showMetadata: Bool = true
    
    var title:String = "Quotes" //Default value for title
    private var basePredicate :NSPredicate = NSPredicate(value: true)
    
    var body: some View {
        List{
            ForEach(quotes){ item in
                NavigationLink(value: item){
                    VStack{
                        QuoteAuthorLabel(quote: item)
                            .frame(maxWidth: .infinity)
                    }
                    .padding()
                    .contextMenu{
                            
                            Button(action: {
                                updatter.updateEntity = .quote(item)
                            }, label: {Label.editLabel})
                            
                            Button(action: {
                                updatter.deleteEntity = .quote(item)
                            }, label: {Label.deleteLabel})
                            Button(action: {item.favorite.toggle()}, label: {Label.favoritesLabel})
                        }
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search for Quotes")
        .onChange(of: searchText, perform: updatePredicate)
        .responsiveNavigationTitle(title, subtitle: subtitleString)
        
    }
    
    /// Shows the current items on screen.
    var subtitleString:String{
        let nsfr = NSFetchRequest<NSFetchRequestResult>(entityName: "Quote")
        nsfr.predicate = basePredicate
        guard let total = try? managedObjectContext.count(for: nsfr) else {
            return "error"
        }
        let totalString = total.formatted(.number)
        if total == quotes.count {
            return "Showing all \(totalString)"
        }else{
            return "Showing \(quotes.count.formatted(.number)) out of \(totalString)"
        }
    }
}

//Actions and inits
extension QuoteList{
    
    /// initialier based on a predicate. and a title
    init(predicate:NSPredicate = NSPredicate(value: true), title:String? = nil){
        let sort = SortDescriptor(\Quote.quoteText)
        let fr = FetchRequest(sortDescriptors: [sort], predicate: predicate, animation: .default)
        self.basePredicate = predicate
        self._quotes = fr
        if let title = title {
            self.title = "Quotes for " + title
        }
    }
    
    /// Returns the mixed Predicate or the base depending on the search string
    func updatePredicate(_ searchString:String){
        if searchString.isEmpty {
            quotes.nsPredicate = basePredicate
        }else{
            let newPredicate = NSPredicate(format: "quoteText CONTAINS[cd] %@", searchString)
            quotes.nsPredicate = NSCompoundPredicate(type: .and, subpredicates: [basePredicate, newPredicate])
        }
    }
}

#Preview{
    
    let moc = PersistenceController.preview.container.viewContext
    
    return QuoteList()
            .environment(\.managedObjectContext, moc)
    
}
