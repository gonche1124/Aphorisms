////
////  SingleQuoteView.swift
////  Aphorisms
////
////  Created by Andres Gonzalez Casabianca on 4/13/23.
////
//
//import SwiftUI
//import CoreData
//
//struct EnterQuoteViewStruct: View {
//    
//    //Environment:
//    @Environment(\.managedObjectContext) private var viewContext
//    @Environment(\.presentationMode) var presentationMode
//    
//    //Controls:
//    @State private var quote:QuoteStruct = .empty
//    private var managedObjectID:NSManagedObjectID? = nil
//
//    //Core Data Arrays
//    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)]) var authors: FetchedResults<Author>
//    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)]) var themes:FetchedResults<Theme>
//    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)]) var tags:FetchedResults<Tag>
//    
//    //Contants
//    let viewTitle:String
//    let buttonTitle:String
//    
//    var body: some View {
//        NavigationStack{
//            Form{
//                Section(quoteSectionTitle){
//                    TextField("Quote:", text: $quote.quoteText, prompt: Text("type the quote"), axis: .vertical)
//                        .lineLimit(4...10)
//                    Toggle("Favorite", isOn: $quote.favorite)
//                }
//                //Author
//                Section {
//                    Picker(selection: $quote.author.name, label: Text("Author")){
//                        Text("Select an Author").tag(AuthorStruct.empty.name)
//                        ForEach(authors){ author in
//                            Text(author.unwrappedName).tag(author.unwrappedName)
//                        }
//                    }
//                }
//                
//                //Theme
////                Section(content: {
////                    AdvancedPicker(selectionSet: $quote.topics, posibilitiesList: themes.map{$0.themeStruct}, labelTitle: "Themes", prompt: "select one or more themes")
////                }, footer: {
////                    Text(quote.topics.map{$0.name}.formatted(.listWrapped(3)))
////                        .font(Font.footnote)
////                        .foregroundColor(.secondary)
////                })
//                
//                //tags
////                Section(content: {
////                    AdvancedPicker(selectionSet:$quote.tags, posibilitiesList:tags.map{$0.tagStruct}, labelTitle: "Tags", prompt:"select one or more tags")
////                }, footer: {
////                    Text(quote.tags.map{$0.name}.formatted(.listWrapped(3)))
////                        .font(Font.footnote)
////                        .foregroundColor(.secondary)
////                })
//                
//            }
//            .padding(.horizontal)
//            .frame(maxWidth:500, minHeight:220)
//            .padding(.vertical)
//            .navigationTitle(viewTitle)
//            .toolbar{
//                ToolbarItem(placement: .primaryAction){ saveButton }
//                ToolbarItem(placement: .cancellationAction){
//                    //Button(action: {presentationMode.wrappedValue.dismiss()}, label: {Button.})
//                    Button("Cancel"){presentationMode.wrappedValue.dismiss()}
//                }
//            }
//        }
//    }
//    
//    /// Enable or disable form
//    var disableSave:Bool {
//        quote.quoteText.count < 5 || quote.authorName.isEmpty //|| quote.themeName.isEmpty
//        //TODO: make 2 cases, one for new and one that is new + enables if something changed. is it worth it?
//    }
//    
//    /// Saves the current quote.
//    func saveOrUpdate(){
//        //Execute on exit
//        defer{
//            try? viewContext.save()
//            presentationMode.wrappedValue.dismiss()
//        }
//        
//        //Checks if we are editing an item, otherwise creates a new quote
//        guard let itemID = managedObjectID else {
//            //Creates a new one
//            let _ = Quote(fromStruct: quote, in: viewContext)
//            return
//        }
//        //Checks to see if itemID is a Quote.
//        guard let item = viewContext.object(with: itemID) as? Quote else { return }
//        try? item.update(from: quote)
//    }
//    
//    ///Quote section title
//    var quoteSectionTitle:String{
//        #if os(iOS)
//        "Quote"
//        #else
//        ""
//        #endif
//    }
//    
//    
//    /// Save Button
//    var saveButton:some View{
//        Button(action: saveOrUpdate){
//            Text(buttonTitle)
//                .frame(maxWidth: .infinity)
//        }
//        .disabled(disableSave)
//    }
//}
//
////Adds the quote type to display and the initializers
////MARK: - Initializers
//extension EnterQuoteViewStruct {
//    
//    /// Default initializer
//    init(_ type:SingleQuoteViewType = .new) {
//        self.viewTitle = type == .new ? "New Quote" : "Update Quote"
//        self.buttonTitle = type == .new ? "Save" : "Update"
//        if case SingleQuoteViewType.update(let value) = type{
//            self._quote = State(initialValue: value.quoteStruct)
//            self.managedObjectID = value.objectID
//        }
//    }
//    
//    //Enum that determines the type of view to present. Conformance so it can be used in sheets.
//    enum SingleQuoteViewType:Equatable, Hashable, Identifiable{
//        var id: Self{ return self}
//        
//        case new, update(_ quote:Quote)
//    }
//}
//
//
//
////MARK: - Preview
////struct SingleQuoteView_Previews: PreviewProvider {
////    
////    static var previews: some View {
////        
////            EnterQuoteViewStruct()
////                .frame(width:300)
////                .previewOn(.Mac)
////            
////            EnterQuoteViewStruct()
////                .previewOn(.iPhone)
////            
////    }
////}
