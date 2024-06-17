//
//  TagPicker.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/29/23.
//

import SwiftUI

struct TagPicker: View {
    
    @ObservedObject var quote:Quote
    
    ///Determines if it is presenting the view to selected the themes.
    // only used in macOS
    @State private var isPresenting:Bool = false
    
    var body: some View {

        LabeledContent(content: {
            #if os(iOS)
            NavigationLink(destination: {
                TagSelection(selectedItems: $quote.tagSet)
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
                TagSelection(selectedItems: $quote.tagSet)
                    .frame(width: 350, height: 400)
            }
            #endif

        }, label: {
            Text("Tags")
        })
    }
    
    /// Text displat in the button for the Theme Selector
    var labelTitle:String{
        guard !quote.tagArray.isEmpty else {
            return "Add tags"
        }
        return "\(quote.tagArray.count) selected"
    }
    
    var pickerLabel:some View{
        HStack{
            Spacer()
            Text(labelTitle)
        }
    }
}

#warning("Fix preview")
//#Preview {
//    let moc = PersistenceController.preview.container.viewContext
//    let quote = PersistenceController.previewQuotes.first!
//    return Form{
//        TagPicker(quote: quote)
//    }.environment(\.managedObjectContext, moc)
//}
