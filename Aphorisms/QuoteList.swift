//
//  QuoteList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData

struct QuoteList: View {
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.quoteText)], animation: .default)
    var quotes:FetchedResults<Quote>
    
    @State private var searchText = ""
    
    var title:String = "Quotes"
    
    private var basePredicate :NSPredicate = NSPredicate(value: true)
    
    var body: some View {
        List{
            ForEach(quotes){ item in
                NavigationLink(value: item){
                    QuoteCell(quote: item)
                        .padding(.horizontal)
                        .padding(.bottom)
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search for Quotes")
        .onChange(of: searchText) { newValue in
            quotes.nsPredicate = newValue.isEmpty ? basePredicate : NSPredicate(format: "quoteText CONTAINS %@", newValue)
                }
//        {
//            ForEach(quotes) { result in
//                Text("Are you looking for \(result.unwrappedAuthorName)?").searchCompletion(result.unwrappedAuthorName)
//            }
//        }
        .responsiveNavigationTitle(title, subtitle: "Showing \(quotes.count.formatted(.number))")
    }
    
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
}

//init(_ forPredicate:NSPredicate = .tp) {
//    print("Will create View for predicate: \(forPredicate)")
//    //let quoteSort: SortDescriptor = SortDescriptor(\Quote.quoteBody, order: .reverse)
//    let qfr:FetchRequest<Quote> = FetchRequest(sortDescriptors: Quote.sortDescriptor, predicate: forPredicate, animation: .default)
//    _quotes = qfr
//    basePredicate = forPredicate
//    testString = forPredicate.description
//    print("Did create View for predicate: \(forPredicate)")
//}

//MARK: - Cell View
struct QuoteCell:View{
    var quote:Quote
    
    var body: some View{
        Grid(alignment: .leading, verticalSpacing: 5){
            GridRow{
                Text(quote.unwrappedQuoteText)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            }
            
            GridRow{
                Text(quote.unwrappedAuthorName)
                    .multilineTextAlignment(.leading)
                    .foregroundColor(.secondary)
                    .gridCellAnchor(UnitPoint(x: 0.65, y: 0))
            }
        }
    }
}

//MARK: - Preview
struct QuoteList_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack{
            QuoteList()
        }
        .environment(\.managedObjectContext, previewContext)
        
        NavigationStack{
            QuoteList()
        }
        .previewOn(.iPhone)
        .environment(\.managedObjectContext, previewContext)
    }
}
