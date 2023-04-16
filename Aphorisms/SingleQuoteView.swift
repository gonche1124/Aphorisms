//
//  SingleQuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/13/23.
//

import SwiftUI

struct SingleQuoteView: View {
    
    var quote:Quote
    
    var body: some View {
        VStack{
            Text("Title")
                .font(.title)
            Text(quote.quoteText)
            Text("Favorite")
            Text("Author")
            Text("Author Name")
            Text("Theme")
            Text("Theme name")
        }
    }
}

//MARK: - Preview
struct SingleQuoteView_Previews: PreviewProvider {
    static var previews: some View {
        SingleQuoteView(quote: Quote(quoteText: "Test Quote"))
    }
}
