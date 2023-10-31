//
//  ThemePicker.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/26/23.
//

import SwiftUI
import CoreData

struct ThemePicker: View {
    
    @ObservedObject var quote:Quote
    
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
                }, label: { pickerLabel })
            #endif

        }, label: {
            Text("Theme")
        })
        #if os(macOS)
        .popover(isPresented: $isPresenting){
            ThemeSelection(selectedItems: $quote.themesSet)
                .frame(width: 350, height: 400)
        }
        #endif
    }
    
    /// Text displat in the button for the Theme Selector
    var labelTitle:String{
        /// No current selection.
        guard !quote.themesArray.isEmpty else {
            return "Select a Theme"
        }
        return "\(quote.themesArray.count) selected"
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

#Preview {
    
    let moc = PersistenceController.preview.container.viewContext
    let singleQuote = PersistenceController.previewQuotes.first!
    
    return Form{
        ThemePicker(quote: singleQuote)
        }
    //.padding()
    .environment(\.managedObjectContext, moc)
    .frame(width:400, height:200)
}


