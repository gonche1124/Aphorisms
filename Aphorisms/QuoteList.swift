//
//  QuoteList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct QuoteList: View {
    
    var myString:String = "test"
    let testCases:[QuoteStruct] = mockQuotes
    
    @State private var searchText = ""
    
    var body: some View {
        List{
            ForEach(testCases){ item in
                NavigationLink(value: item){
                    QuoteCell(quote: item)
                        .padding(.horizontal)
                        .padding(.bottom)
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search for Quotes")
        .responsiveNavigationTitle("Quotes", subtitle: "Showing 34454")
    }
}

//MARK: - Cell View
struct QuoteCell:View{
    var quote:QuoteStruct
    
    var body: some View{
        Grid(alignment: .leading, verticalSpacing: 5){
            GridRow{
                Text(quote.quoteText)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            }
            
            GridRow{
                Text(quote.authorName)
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
        
        NavigationStack{
            QuoteList()
        }
        .previewOn(.iPhone)
    }
}
