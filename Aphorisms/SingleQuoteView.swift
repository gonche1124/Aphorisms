//
//  SingleQuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/13/23.
//

import SwiftUI

struct SingleQuoteView: View {
    
    @State private var isFavorite = true
    @State private var author = "John Wittgenstein"
    @State private var topic = "Courage"
    @State private var quote = "There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pain.There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pain."
    
    var body: some View {
      
            Form{
                //Text("New Quote")
                
                Text("New Quote")
                    .font(.title)
                    .listRowBackground(Color.clear)
                
                
                Section(quoteSectionTitle){
                    TextField("Quote:", text: $quote, prompt: Text("type the qiuote here"), axis: .vertical)
                        .lineLimit(4...10)
                    Toggle("Favorite", isOn: $isFavorite)
                }
                
                authorField
                themeField
                
                Button(action: {}){
                    Text("Save")
                        .frame(maxWidth: .infinity)
                }
                
            }
            //.padding()
      
      
        
    }
    
    ///Quote section title
    var quoteSectionTitle:String{
        #if os(iOS)
        "Quote"
        #else
        ""
        #endif
    }
    
    /// Author field that is platform specific.
    var authorField:some View{
        #if os(iOS)
        Section("Author"){
            TextField("Author", text: $author)
        }
        #else
        TextField("Author:", text: $author)
        #endif
    }
    
    /// Theme field that is platform specific
    var themeField:some View {
        #if os(iOS)
        Section("Theme"){
            TextField("Theme", text: $topic)
        }
        #else
        TextField("Theme:", text: $topic)
        #endif
    }
    
}

//MARK: - Preview
struct SingleQuoteView_Previews: PreviewProvider {
    
    static var previews: some View {
        
            SingleQuoteView()
                .frame(width:300)
            
            SingleQuoteView()
                .previewOn(.iPhone)
            
    }
}
