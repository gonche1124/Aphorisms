//
//  ModifyQuote.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/27/23.
//

import SwiftUI
import CoreData

struct ModifyQuote: View {
    
    @ObservedObject var quote:Quote
    
    
    var body: some View {
        Text("")
        Form{
            Section("Quoteee"){
                TextField("Quote", text: $quote.editableQuoteText, prompt: Text("type the quote"), axis: .vertical)
                    .lineLimit(4...10)
           
                Toggle("Favorite", isOn: $quote.favorite)
            }
            
            //Theme
            Section(content: {
                ThemePicker(quote: quote)
            }, footer: {
                Text(themesFooter)
                    .font(.footnote)
                    .foregroundStyle(Color.secondary)
                
            })

        }
        .padding()
    }
    
    /// Themes Footer
    var themesFooter:String{
        let topics = quote.themesArray.map{$0.unwrappedName}
        if topics.isEmpty || topics.count == 0 {
            return ""
        }
        return topics.formatted(.listWrapped(3))
    }
}


#Preview {
    let fQuote = PersistenceController.previewQuotes.first!
    return ModifyQuote(quote: fQuote)
        .frame(width: 400, height: 300)
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
