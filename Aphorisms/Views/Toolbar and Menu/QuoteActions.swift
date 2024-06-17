//
//  QuoteActions.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/9/23.
//

import SwiftUI

struct QuoteActions: View {
    
    @EnvironmentObject var updatter: AppModel
    @Environment(\.colorScheme) var colorScheme
    @ObservedObject var quote: Quote
    
    
    var body: some View {
        mainBody
    }
    
    @ViewBuilder
    var mainBody: some View{
        
        //Favorite:
        Button(action: {quote.favorite.toggle()}, label: {
            Group{
                quote.favorite ? Label.favoritesLabelFalse : Label.favoritesLabelTrue
            }
        })
        
        //Edit Label
        Button(action: {updatter.updateEntity = .quote(quote)}, label: {
            Group{
                colorScheme == .dark ?  Label.editLabelDark : Label.editLabelLight
            }
            
        })
        
        //Share
        ShareLink(item: quote, message: Text("message"),
                  preview: SharePreview(quote.unwrappedQuoteText) )
        Divider()
        
        //Delete
        Button(role: .destructive, action: {updatter.deleteEntity = .quote(quote)}, label: { Label.deleteLabel})
    }
}

#warning("Fix preview")
//#Preview {
//    let qq = PersistenceController.previewQuotes[0]
//    return QuoteActions(quote: qq)
//}
