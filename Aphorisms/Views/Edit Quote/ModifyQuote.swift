//
//  ModifyQuote.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/27/23.
//

import SwiftUI
import CoreData
//1Z9758RW7824567128



struct ModifyQuote: View {
    
    //Environment variables
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.managedObjectContext) private var viewContext
    
    @ObservedObject var quote:Quote
    
    var viewType:EditType = .edit
    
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
            .padding()
            .frame(width:400, height:300)
            .navigationTitle(viewType.windowTitle)
            .interactiveDismissDisabled(true)
            .toolbar{
                ToolbarItem(placement: .primaryAction){
                    Button(viewType.buttonTitle){
                        print("save")
                    }
                    .disabled(!quote.saveable)
                }
                ToolbarItem(placement: .cancellationAction){
                    //Button(action: {presentationMode.wrappedValue.dismiss()}, label: {Button.})
                    Button("Cancel"){presentationMode.wrappedValue.dismiss()}
                }
            }
            .onDisappear{
                print("bbbeing dismisss")
            }
        }
    }
    
    /// Themes Footer
    var themesFooter:String{
        let topics = quote.themesArray.map{$0.unwrappedName}
        if topics.isEmpty || topics.count == 0 {
            return ""
        }
        return topics.formatted(.listWrapped2(3))
    }
    
    /// Tags Footer
    var tagsFooter:String{
        let tags = quote.tagArray.map{$0.unwrappedName}
        if tags.isEmpty || tags.count == 0 {
            return ""
        }
        return tags.formatted(.listWrapped2(3))
    }
    
    /// Dismiss action
    func onDismiss(){
        print("think through")
        if self.viewType == .new {
            
        }else {
            
        }
    }
    
    /// onSave or onCreate action
    func onSaveOrCreate(){
        do{
            try? viewContext.save()
        }catch{
            print("Could not save the changes")
        }
    }
}

extension ModifyQuote{
    init(_ quote:Quote, intent: EditType = .edit){
        self.quote = quote
        self.viewType = intent
    }
}


#Preview {
    let fQuote = PersistenceController.previewQuotes.first!
    return ModifyQuote(quote: fQuote)
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
