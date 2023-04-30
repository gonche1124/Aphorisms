//
//  QuoteList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct QuoteList: View {
    
    var myString:String = "test"
    let testCases:[Quote] = mockQuotes
    
    @State private var searchText = ""
    
    var body: some View {
        List{
            ForEach(testCases){ item in
                Text(item.quoteText)
            }
        }
        //.searchable(text: $searchText, prompt: "Search for Quotes")
        .navigationTitle("Quotes")
    }
}

struct QuoteList_Previews: PreviewProvider {
    static var previews: some View {
        QuoteList()
    }
}
