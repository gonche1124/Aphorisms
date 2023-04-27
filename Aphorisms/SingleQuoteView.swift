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
    @State private var quote = "There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pain.There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pain."
    
    var body: some View {
        
        Form{
            Section("Quote"){
                TextField("Quote", text: $quote, prompt: Text("aaaa"), axis: .vertical)
                    .lineLimit(4)
                Toggle("Favorite", isOn: $isFavorite)
            }
            authorField
            themeField
            
            //Spacer()
            //HStack{
                Button("Save", action: {print("Save")})
                .frame(maxWidth: .infinity)
                .border(.pink)

                Button("Cancel", action: {print("Cancel")})
            //}
            .border(.green)


        }
        //.formStyle(.grouped)
        .padding()
        .border(.blue)
        .padding()
        
    }
    
    /// Author field that is platform specific.
    var authorField:some View{
        #if os(iOS)
        Section("Author"){
            TextField("Author", text: $author)
                .border(.green)
        }
        #else
        TextField("Author", text: $author)
            .border(.green)
        #endif
    }
    
    /// Theme field that is platform specific
    var themeField:some View {
        #if os(iOS)
        Section("Theme"){
            TextField("Theme", text: $topic)
                .border(.green)
        }
        #else
        TextField("Theme", text: $topic)
            .border(.green)
        #endif
    }
    
}

//MARK: - Preview
struct SingleQuoteView_Previews: PreviewProvider {
    
    static var testString:String = "There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pa in."
    
    static var previews: some View {
        SingleQuoteView()
            .frame(minWidth: 300, idealWidth: 300, maxWidth: 300, minHeight: 200, idealHeight: 250, maxHeight: .infinity, alignment:.top )
            //.frame(width:300, height: 250, maxHeight:.infinity)
            
        SingleQuoteView()
            .previewDevice(PreviewDevice(rawValue: "iPhone 14 Pro Max"))
            
    }
}
