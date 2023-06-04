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
    @State private var quote:QuoteStruct = .empty
    private var managedObjectID:NSManagedObjectID? = nil
    //private var canSave:Bool = false

    //Core Data Arrays
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)]) var authors: FetchedResults<Author>
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)]) var themes:FetchedResults<Theme>
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)]) var tags:FetchedResults<Tag>
    
    var viewType:SingleQuoteViewType
    
    var body: some View {
        NavigationStack{
            Form{
                Section(quoteSectionTitle){
                    TextField("Quote:", text: $quote.quoteText, prompt: Text("type the quote"), axis: .vertical)
                        .lineLimit(4...10)
                        //.frame(maxWidth: 450)
                        .padding(.horizontal)
                    Toggle("Favorite", isOn: $quote.favorite)
                }
                Section{
                    authorElementView
                }
                .padding(.horizontal)
                
                Section(content: {themeElementView}, footer: { themeElementSelectionText })
                    .padding(.horizontal)
                
                Section(content: {tagElementView}, footer: { tagElementSelectionView })
                    .padding(.horizontal)
                
            }
            .frame(maxWidth:500, minHeight:220)
            .padding(.vertical)
            .navigationTitle(viewType.title)
            .toolbar{
                ToolbarItem(placement: .primaryAction){ saveButton }
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancel"){presentationMode.wrappedValue.dismiss()}
                }
            }
        }
    }
    
    /// Enable or disable form
    var disableSave:Bool {
        quote.quoteText.count < 5 || quote.authorName.isEmpty //|| quote.themeName.isEmpty
        //TODO: make 2 cases, one for new and one that is new + enables if something changed. is it worth it?
    }
    
    /// Saves the current quote.
    func saveOrUpdate(){
        switch viewType {
            case .new:
                let newQuote = Quote(fromStruct: quote, in: viewContext)
            case .update( let value):
                try? value.update(from: quote)
        }
        
        try? viewContext.save()
        presentationMode.wrappedValue.dismiss()
    }
}



//MARK: - View Elements
extension EnterQuoteView {
    ///Quote section title
    var quoteSectionTitle:String{
        #if os(iOS)
        "Quote"
        #else
        ""
        #endif
    }
    
    /// Theme Element
    var themeElementView: some View{
        AdvancedPicker(selectionSet: $quote.topics, posibilitiesList: themes.map{$0.themeStruct}, labelTitle: "Themes", prompt: "select one or more themes")
    }
    
    var themeElementSelectionText: some View{
        Text(quote.topics.map{$0.name}.formatted(.listWrapped(3)))
            .font(Font.footnote)
            .foregroundColor(.secondary)
    }
    
    /// Author Element
    var authorElementView: some View{
            Picker(selection: $quote.author.name, label: Text("Author")){
                Text("Select an Author").tag(AuthorStruct.empty.name)
                ForEach(authors){ author in
                    Text(author.unwrappedName).tag(author.unwrappedName)
                }
            }
    }
    
    /// Tag Element
    var tagElementView:some View{
        AdvancedPicker(selectionSet:$quote.tags, posibilitiesList:tags.map{$0.tagStruct}, labelTitle: "Tags", prompt:"select one or more tags")
    }
    
    /// Tag view of selection
    var tagElementSelectionView:some View{
        Text(quote.tags.map{$0.name}.formatted(.listWrapped(3)))
            .font(Font.footnote)
            .foregroundColor(.secondary)
    }
    
    /// Save Button
    var saveButton:some View{
        Button(action: saveOrUpdate){
            Text(viewType.actionTitle)
                .frame(maxWidth: .infinity)
        }
        .disabled(disableSave)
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
        }
        
    }
    
    enum SingleQuoteViewType{
        case new, update(_ quote:Quote)
        
        var title:String{
            self == .new ? "New Quote" : "Update Quote"
        }
        
        var actionTitle:String{
            self == .new ? "Save" : "Update"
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
