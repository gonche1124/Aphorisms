//
//  SingleQuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/13/23.
//

import SwiftUI

struct EnterQuoteView: View {
    
    @State private var isFavorite = true
    @State private var author = loremIpsumAuthorList.randomElement() ?? "aa"
    @State private var topic = loremIpsumTheme.randomElement() ?? "bb"
    @State private var quote = "There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pain.There is no one who loves pain itself, who seeks after it and wants to have it, simply because it is pain."
    
    //Controls:
    @State private var canSave:Bool = false

    @Environment(\.presentationMode) var presentationMode
    
    var viewType:SingleQuoteViewType
    
    //Temporary
    var authorList = loremIpsumAuthorList
    var themeList = loremIpsumTheme
    
    //test:
    @State private var pickerSelection = "One"
    private var testArray = (1..<100).map{"Num \($0)"}
    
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
                Picker(selection: $author, label: Text("Author")) {
                    ForEach(Array(Set(loremIpsumAuthorList)), id: \.self) {
                           Text($0).tag($0)
                    }
                }
                .padding(.horizontal)
                
                Picker(selection:$topic, label:Text("Theme")){
                    ForEach(Array(Set(loremIpsumTheme)), id: \.self){
                        Text($0).tag($0)
                    }
                }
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
    
    /// TESTING
    var authorFieldPicker:some View{
        #if os(iOS)
        Section("Author"){
            NavigationLink(destination: {
                SelectionListView()
                
            }, label: {
                //Text("Author:")
                //TextField("My title", text: $pickerSelection)
                    
                LabeledContent(content: {
                    Text(pickerSelection)
                }, label: {
                    Text("Author:")
                })
            })
        }
        #else
        NavigationLink(destination: {
            SelectionListView()
            
        }, label: {
            LabeledContent(content: {
                Text(pickerSelection)
                    //.padding(.leading)
                    .frame(maxWidth:.infinity, alignment: .leading)
                    //.background(Color.primary.colorInvert())
                    //.buttonStyle(.borderedProminent)
                    //.textFieldStyle(.squareBorder)
            }, label: {
                Text("Author:")
            })

        })
        #endif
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
        case new, update(_ quote:QuoteStruct)
        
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
