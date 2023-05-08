//
//  QuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/6/23.
//

import SwiftUI

struct QuoteView: View {
    
    var quote:Quote
    
    @State private var isEditing:Bool = false //present Modal
    
    var body: some View {
        VStack{
            Text(quote.quoteText)
            Text(quote.authorName)
            Text(quote.themeName)
            Text("Total tags: \(quote.tags.count)")
        }
        .toolbar{
            Menu(content: {
                Button(action: {}, label: {
                    Label("Delete Quote", systemImage: "trash")
                })
                Button(action: {}, label: {
                    Label("Love Quote", systemImage: "heart")
                })
                Button(action: {}, label: {
                    Label("Share Quote", systemImage: "square.and.arrow.up")
                })
                Button(action: {isEditing.toggle()}, label: {
                    Label("Edit Details", systemImage: "pencil")
                })
            }, label: {Label("More Actions", systemImage: "ellipsis.circle")})
        }
    }
        
}

struct QuoteView_Previews: PreviewProvider {
    static var previews: some View {
        
            QuoteView(quote: mockQuotes.first!)
        
        
    }
}
