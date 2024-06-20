//
//  ModifyQuote.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/27/23.
//

import SwiftUI
//1Z9758RW7824567128

struct ModifyQuote: View {
    
    //Environment variables
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.modelContext) private var modelContext
    
    @Bindable var quote:Quote
    
    var viewType:EditType = .edit // helps set up the right titles
    
    var body: some View {
        NavigationStack{
            Form{
                Section("Quoteee"){
                    TextField("Quote", text: $quote.editableQuoteText, prompt: Text("type the quote"), axis: .vertical)
                        .lineLimit(6, reservesSpace: true)
                    Toggle("Favorite", isOn: $quote.favorite)
                }
                
                //Author
                Section{ AuthorPicker(quote: quote) }
                
                //Theme
                Section(content: { ThemePicker(quote: quote)}, footer: {
                    Text(themesFooter)
                        .selectionSubtitle()
                })
                
                //Tags
                Section(content: { TagPicker(quote: quote)}, footer: {
                    Text(tagsFooter)
                        .selectionSubtitle()
                })
            }
            #if os(macOS)
            .padding()
            .frame(width:400, height:300)
            #endif
            .navigationTitle(viewType.windowTitle)
            .interactiveDismissDisabled(true)
            .toolbar{
                ToolbarItem(placement: .primaryAction){
                    Button(viewType.buttonTitle, action: saveOrCreate)
                        .disabled(!canSave)
                }
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancel"){presentationMode.wrappedValue.dismiss()}
                }
            }
            .onDisappear{
                print("bbbeing dismisss")
            }
        }
    }
    
    /// Can Save or Update Quote
    var canSave:Bool{
        false //TODO: Implement
        //!quote.unwrappedQuoteText.isEmpty && quote.author != nil && !quote.themesArray.isEmpty
    }
    
    /// Themes Footer
    var themesFooter:String{
        let topics = quote.sortedThemes.map{$0.unwrappedName}
        return topics.isEmpty ? "" : topics.formatted(.listWrapped2(3))
    }
    
    /// Tags Footer
    var tagsFooter:String{
        let tags = quote.sortedTags.map{$0.unwrappedName}
        return tags.isEmpty ? "" : tags.formatted(.listWrapped2(3))
    }
    
    /// onSave or onCreate action
    func saveOrCreate(){
        do{
            try modelContext.save()
            presentationMode.wrappedValue.dismiss()
        }catch let error as NSError{
            print("Could not save the changes: \(error.description)")
        }
    }
}

/// custom initializer
extension ModifyQuote{
    init(_ quote:Quote, intent: EditType = .edit){
        self.quote = quote
        self.viewType = intent
    }
}

#warning("Fix preview")
//#Preview {
//    let fQuote = PersistenceController.previewQuotes.first!
//    return ModifyQuote(quote: fQuote)
//        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
//}
