//
//  QuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/6/23.
//

import SwiftUI
import CoreData

struct QuoteView: View {
    
    //Environment Variables
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    
    @ObservedObject var quote:Quote
    @State private var isEditing:Bool = false //present Modal
    @State private var willDelete:Bool = false
    
    @State private var confirmDeletion:Bool = false
    @State private var deleteQuote:NSManagedObject?
    
    var body: some View {
        VStack(spacing:10){
            topView
            Spacer()
            QuoteAuthorLabel(quote: quote)
            Spacer()
            TagBox(quote: quote)
        }
        .padding()
        .toolbar{
            Menu(content: {
                Button(action: {isEditing.toggle()}, label: {Label.editLabel})
                Button(action: toggleFavorite, label: {
                    quote.favorite ? Label.unloveLabel : Label.loveLabel
                })
                Button(action:shareQuote, label: {Label.shareLabel})
                Divider()
                Button(role: .destructive, action: deleteCurrentQuote, label: { Label.deleteLabel})
                
            }, label: {Label.moreActions})
        }
        .confirmDeleteAction(isPresenting: $confirmDeletion, data: $deleteQuote, onDismiss: { dismiss() })
        .sheet(isPresented: $isEditing){
            //EnterQuoteViewStruct(.update(quote))
            //TODO: add # for macOS specific
            ModifyQuote(quote: quote)
        }
    }
    
    /// View that includes the heart and the Theme name
    var topView: some View{
        HStack{
            Image(systemName: (quote.favorite ? "heart.fill" : "heart"))
                .imageScale(.large)
            Spacer()
            Text(quote.themesArray.map{$0.unwrappedName}.formatted(.listWrapped2(3)))
                .textCase(.uppercase)
                .bold()
                .foregroundColor(.accentColor)
        }
    }
}

//MARK: - Actions
extension QuoteView{
    
    //toggles fav.
    func toggleFavorite(){
        self.quote.favorite.toggle()
        try? viewContext.save()
        
    }
    
    //Deletes the current quote.
    func deleteCurrentQuote(){
        confirmDeletion = true
        deleteQuote = self.quote
//        viewContext.delete(quote)
//        try? viewContext.save()
        dismiss()
    }
    
    func shareQuote(){
        // TODO:Implement
        print("\(#file):\(#line) : \(#function))")
    }
    
}


//MARK: - Preview
#Preview {
    
    let quote = PersistenceController.previewQuotes[6]
    let moc = PersistenceController.preview.container.viewContext
    
    return QuoteView(quote: quote)
            .frame(maxWidth:450)
            .environment(\.managedObjectContext, moc)
}


