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
            quoteText
            authorNameView
            Spacer()
            tagBox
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
            EnterQuoteView(.update(quote))
        }
//        .confirmationDialog("Are you sure you want to delete it?", isPresented: $willDelete) {
//            Button("Delete", role: .destructive, action: deleteQuote)
//        }
    }
    
    /// View that includes the heart and the Theme name
    var topView: some View{
        HStack{
            Image(systemName: (quote.favorite ? "heart.fill" : "heart"))
                .imageScale(.large)
            Spacer()
            Text(quote.themesArray.map{$0.unwrappedName}.formatted(.listWrapped()))
                .textCase(.uppercase)
                .bold()
                .foregroundColor(.accentColor)
        }
    }
    
    /// View of the  Quote
    var quoteText: some View{
        Text(quote.unwrappedQuoteText)
            .font(.title2)
            .multilineTextAlignment(.center)
            .italic()
            .padding(.horizontal)
    }
    
    /// View of the author name.
    var authorNameView: some View {
        Text(quote.unwrappedAuthorName)
            .foregroundColor(.secondary)
            .font(.title3)
            .frame(maxWidth:.infinity,alignment: Alignment.init(horizontal: .leadingTwoThirds, vertical: .center))
    }
    
    /// Tag Box
    var tagBox: some View{
        GroupBox(content: {
            HStack{
                ForEach(quote.tagArray){ tag in
                    Text("\(tag.unwrappedName)")
                        .padding(.horizontal)
                        .background(Capsule().fill(.blue))
                }
                Spacer()
            }
        }, label: {
            Text("Total Tags: \(quote.tagArray.count)")
        })
        .frame(maxWidth: .infinity, alignment: .leading)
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



//TODO: move to Framework
private struct SecondThirdAlignment: AlignmentID {
    static func defaultValue(in context: ViewDimensions) -> CGFloat {
        (context.height / 3)*2
    }
}

private struct LeadingTwoThirdsAlignment:AlignmentID{
    static func defaultValue(in context: ViewDimensions) -> CGFloat {
        (context.width / 3) * 2
    }
}

extension HorizontalAlignment{
    static let leadingTwoThirds = HorizontalAlignment(LeadingTwoThirdsAlignment.self)
}

extension VerticalAlignment {
    static let secondThird = VerticalAlignment(SecondThirdAlignment.self)
}




//MARK: - Preview
struct QuoteView_Previews: PreviewProvider {
    
    static var previews: some View {
        let sampleQuote = Quote(fromStruct: QuoteStruct(quoteText: "Sample quote",
                                                        author: AuthorStruct(name: "John Doe"),
                                                        topics: [ThemeStruct(name: "love")],
                                                        tags: []),
                                in: previewContext)
        
        return QuoteView(quote: sampleQuote)
                .frame(maxWidth:450)
                .environment(\.managedObjectContext, previewContext)
    }
}
