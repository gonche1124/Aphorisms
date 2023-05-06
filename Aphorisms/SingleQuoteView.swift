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
    
    //Controls:
    @State private var canSave:Bool = false
    
    var viewType:SingleQuoteViewType
    
    var body: some View {
      
            Form{
                Text(viewType.title)
                    .font(.title)
                    .listRowBackground(Color.clear)
                
                Section(quoteSectionTitle){
                    TextField("Quote:", text: $quote, prompt: Text("type the qiuote here"), axis: .vertical)
                        .lineLimit(4...10)
                    Toggle("Favorite", isOn: $isFavorite)
                }
                
                authorField
                themeField
                saveButton
            }
            .toolbar{
                //Make conditionall on type
                Button("Trash"){}
                Button("Share"){}
                Button("Edit"){}
            }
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
    
    /// Save Button
    var saveButton:some View{
        Button(action: {}){
            Text("Save")
                .frame(maxWidth: .infinity)
        }
        .disabled(!canSave)
    }
    
}

//Adds the quote type to display and the initializers
extension SingleQuoteView {
    
    /// Default initializer
    init(_ type:SingleQuoteViewType = .new) {
        self.viewType = type
    }
    
    enum SingleQuoteViewType{
        case new, update(quote:Quote)
        
        var title:String{
            self == .new ? "New Quote" : "Update Quote"
        }
    }
}


extension SingleQuoteView.SingleQuoteViewType:Equatable{
    
}


//MARK: - Preview
struct SingleQuoteView_Previews: PreviewProvider {
    
    static var previews: some View {
        
            SingleQuoteView()
                .padding()
                .frame(width:300)
                .previewOn(.Mac)
            
            SingleQuoteView()
                .previewOn(.iPhone)
            
    }
}
