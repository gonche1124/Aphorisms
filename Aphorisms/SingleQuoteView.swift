//
//  SingleQuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/13/23.
//

import SwiftUI

struct SingleQuoteView: View {
    
    //var quote:Quote
    //var isFavorite:Bool = true
    
    @State private var isFavorite = true
    @State private var author = "John Wittgenstein"
    @State private var topic = "Courage"
    @State private var quote = "There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pain."
    
    var body: some View {
        Form{
            //Text("Quote")
            //    .font(.title)
            TextEditor(text: $quote)
                .border(.green)
            
            //Text(quote.quoteText)
            //    .multilineTextAlignment(.center)
            //Text("Favorite")
            Toggle("Favorite", isOn: $isFavorite)
            
            TextField("Author:", text: $author)
                .border(.green)
            TextField("Theme:", text: $topic)
                .border(.green)
            Spacer()
            HStack{
                Button("Save", action: {print("Save")})
                Button("Cancel", action: {print("Cancel")})
            }
            //.frame(width: .infinity)
            .border(.green)
            
            
        }
        .padding()
        //.border(.red)
        //.padding()
    }
}

//MARK: - Preview
struct SingleQuoteView_Previews: PreviewProvider {
    
    static var testString:String = "There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pain."
    
    static var previews: some View {
        SingleQuoteView()
            .frame(width:350, height: 400)
        //SingleQuoteView(quote: Quote(quoteText: testString))
        //    .previewDevice(PreviewDevice(rawValue: "iPhone 14 Pro Max"))
            
    }
}
