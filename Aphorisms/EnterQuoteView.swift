//
//  SingleQuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/13/23.
//

import SwiftUI
import CoreData

struct EnterQuoteView: View {
    
    //Environment:
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.presentationMode) var presentationMode
    
    //Controls:
    @State private var canSave:Bool = false
    @State private var quote:QuoteStruct = .empty
    private var managedObjectID:NSManagedObjectID? = nil

    //Core Data Arrays
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)]) var authors: FetchedResults<Author>
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)]) var themes:FetchedResults<Theme>
    
    var viewType:SingleQuoteViewType
    
    var body: some View {
        NavigationStack{
            Form{
                Section(quoteSectionTitle){
                    TextField("Quote:", text: $quote.quoteText, prompt: Text("type the quote here"), axis: .vertical)
                        .lineLimit(4...10)
                        .frame(maxWidth: 450)
                        .padding(.horizontal)
                    Toggle("Favorite", isOn: $quote.favorite)
                }
                
                //Author:
                Picker(selection: $quote.author.name, label: Text("Author")){
                    Text("Select an Author").tag(AuthorStruct.empty.name)
                    ForEach(authors){ author in
                        Text(author.unwrappedName).tag(author.unwrappedName)
                    }
                }
                .padding(.horizontal)
                
                //Theme:
                Picker(selection: $quote.topic.name, label: Text("Theme")){
                    Text("Select a Theme").tag(ThemeStruct.empty.name)
                    ForEach(themes){ topic in
                        Text(topic.unwrappedName).tag(topic.unwrappedName)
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
    
    ///Quote section title
    var quoteSectionTitle:String{
        #if os(iOS)
        "Quote"
        #else
        ""
        #endif
    }
    
    /// Author field that is platform specific.
//    var authorField:some View{
//        #if os(iOS)
//        Section("Author"){
//            TextField("Author", text: $quote.author.name)
//        }
//        #else
//        TextField("Author:", text: $quote.author.name)
//        #endif
//    }
    
    /// Theme field that is platform specific
//    var themeField:some View {
//        #if os(iOS)
//        Section("Theme"){
//            TextField("Theme", text: $quote.theme.name)
//        }
//        #else
//        TextField("Theme:", text: $quote.topic.name)
//        #endif
//    }
    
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
            self._quote = State(initialValue: value.quoteStruct)
            self.managedObjectID = value.objectID
            //TODO: Include the NSMANAgedObjectID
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
