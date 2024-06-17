//
//  QuoteAuthorLabel.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/30/23.
//

import SwiftUI
import CoreData

struct QuoteAuthorLabel: View {
    @ObservedObject var quote:Quote
    
    var body: some View {
        Text(quote.unwrappedQuoteText)
            .font(.title2)
            .multilineTextAlignment(.center)
            .italic()
            .padding(.horizontal)
        Text(quote.unwrappedAuthorName)
            .foregroundColor(.secondary)
            .font(.title3)
            .frame(maxWidth:.infinity,alignment: Alignment.init(horizontal: .leadingTwoThirds, vertical: .center))
            .padding(.top, 2)
    }
}

//#Preview {
//    let quote = PersistenceController.previewQuotes[2]
//    return 
//        VStack {
//            QuoteAuthorLabel(quote: quote)
//        }
//        .padding()
//}
