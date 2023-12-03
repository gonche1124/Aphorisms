//
//  QuoteActions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/9/23.
//

import SwiftUI

//TODO:
//1 - Light View should diplay the Edit icon without filling, in dark mode it should be filled?
//test this out

struct QuoteActions: View {
    
    @EnvironmentObject var updatter: AppModel
    @ObservedObject var quote: Quote
    
    
    var body: some View {
        mainBody
    }
    
    @ViewBuilder
    var mainBody: some View{
        Button(action: {updatter.updateEntity = .quote(quote)}, label: { Label.editLabel })
        ShareLink(item: quote, message: Text("message"),
                  preview: SharePreview(quote.unwrappedQuoteText) )
        Divider()
        Button(role: .destructive, action: {updatter.deleteEntity = .quote(quote)}, label: { Label.deleteLabel})
    }
}


#Preview {
    let qq = PersistenceController.previewQuotes[0]
    return QuoteActions(quote: qq)
}
