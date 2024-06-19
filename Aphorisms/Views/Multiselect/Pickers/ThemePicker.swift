//
//  ThemePicker.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/26/23.
//

import SwiftUI

struct ThemePicker: View {
    
    @Binding var quote:Quote
    
    ///Determines if it is presenting the view to selected the themes.
    // only used in macOS
    @State private var isPresenting:Bool = false
    
    var body: some View {

        LabeledContent(content: {
            #if os(iOS)
            NavigationLink(destination: {
                ThemeSelection(selectedItems: $quote.themesSet)
            }, label: {
                pickerLabel
            })
            #elseif os(macOS)
            Button(action: {
                withAnimation{
                    isPresenting.toggle()
                }
            }, label: {pickerLabel})
            .popover(isPresented: $isPresenting){
               // ThemeSelection(selectedItems: $quote.themes)
                    #warning("Fix")
                    Text("Dummy FIX")
                    .frame(width: 350, height: 400)
            }
            #endif

        }, label: {
            Text("Theme")
        })
    }
    
    /// Text displat in the button for the Theme Selector
    var labelTitle:String{
        /// No current selection.
        guard !quote.themes.isEmpty else {
            return "Select a Theme"
        }
        return "\(quote.themes.count) selected"
    }
    
    
    var pickerLabel:some View{
        HStack{
            Spacer()
            Text(labelTitle)
        }
    }
}

#warning("Fix Preview")
//#Preview {
//    
//    let moc = PersistenceController.preview.container.viewContext
//    let singleQuote = PersistenceController.previewQuotes.first!
//    
//    return Form{
//        ThemePicker(quote: singleQuote)
//        }
//    //.padding()
//    .environment(\.managedObjectContext, moc)
//    .frame(width:400, height:200)
//}


