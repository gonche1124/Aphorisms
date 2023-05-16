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
        .responsiveNavigationTitle("Quotes", subtitle: "Showing \(quotes.count.formatted(.number))")
    }
    
    /// initialier based on a predicate.
    init(predicate:NSPredicate = NSPredicate(value: true)){
        
    }
}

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
