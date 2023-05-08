//
//  SingleQuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/13/23.
//

import SwiftUI

struct EnterQuoteView: View {
    
    @State private var isFavorite = true
    @State private var author = "John Wittgenstein"
    @State private var topic = "Courage"
    @State private var quote = "There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pain.There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pain."
    
    //Controls:
    @State private var canSave:Bool = false
//    @State private var isEditing:Bool = false
    @Environment(\.presentationMode) var presentationMode
    
    var viewType:SingleQuoteViewType
    
    var body: some View {
        NavigationStack{
            Form{
                Section(quoteSectionTitle){
                    TextField("Quote:", text: $quote, prompt: Text("type the quote here"), axis: .vertical)
                        .lineLimit(4...10)
                        .frame(maxWidth: 450)
                        .padding(.horizontal)
                    Toggle("Favorite", isOn: $isFavorite)
                }
                authorField
                    .padding(.horizontal)
                themeField
                    .padding(.horizontal)

            }
            .padding(.vertical)
            .navigationTitle(viewType.title)
            .toolbar{
                ToolbarItem(placement: .primaryAction){
                    Button("Save"){}
                        .disabled(!canSave)
                }
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancel"){presentationMode.wrappedValue.dismiss()}
                }
            }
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
extension EnterQuoteView {
    
    /// Default initializer
    init(_ type:SingleQuoteViewType = .new) {
        self.viewType = type
        if case SingleQuoteViewType.update(let value) = type{
            self._quote = State(initialValue: value.quoteText)
            self._author = State(initialValue: value.authorName)
            self._topic = State(initialValue: value.themeName)
        }
    }
    
    enum SingleQuoteViewType{
        case new, update(_ quote:Quote)
        
        var title:String{
            self == .new ? "New Quote" : "Update Quote"
        }
    }
}

extension EnterQuoteView.SingleQuoteViewType:Equatable{}


//MARK: - Preview
struct SingleQuoteView_Previews: PreviewProvider {
    
    static var previews: some View {
        
            EnterQuoteView()
                .frame(width:300)
                .previewOn(.Mac)
            
            EnterQuoteView()
                .previewOn(.iPhone)
            
    }
}
