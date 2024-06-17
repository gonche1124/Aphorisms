//
//  AuthorPicker.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/29/23.
//

import SwiftUI
import CoreData

struct AuthorPicker: View {
    
    @ObservedObject var quote:Quote
    
    ///Determines if it is presenting the view to selected the themes.
    // only used in macOS
    @State private var isPresenting:Bool = false
    
    var body: some View {

        LabeledContent(content: {
            #if os(iOS)
            NavigationLink(destination: {
                AuthorSelection(selectedAuthor: $quote.author)
            }, label: {
                pickerLabel
            })
            #elseif os(macOS)
            Button(action: {
                withAnimation{
                    isPresenting.toggle()
                }
                }, label: { pickerLabel })
            .popover(isPresented: $isPresenting){
                AuthorSelection(selectedAuthor: $quote.author)
                    .frame(width: 350, height: 400)
            }
            #endif

        }, label: {
            Text("Author")
        })
        
    }
    
    /// Text displat in the button for the Theme Selector
    var labelTitle:String{
        
        guard let author = quote.author else {
            return "Select author"
        }
        return author.unwrappedName
    }
    
    var pickerLabel:AnyView{
        AnyView(
            HStack{
                Spacer()
                Text(labelTitle)
            }
        )
    }
}

#warning("Fix preview")
//#Preview {
//    let quote = PersistenceController.previewQuotes.first!
//    let moc = PersistenceController.preview.container.viewContext
//    let quote2 = PersistenceController.previewQuotes[2]
//    quote2.author = nil
//    return Form{
//        AuthorPicker(quote: quote)
//        AuthorPicker(quote: quote2)
//    }
//    .padding(.horizontal)
//    .environment(\.managedObjectContext,moc )
//    
//}
