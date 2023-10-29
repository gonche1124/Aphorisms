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
    @State private var isPresenting:Bool = false
    
    var body: some View {

        LabeledContent(content: {
            NavigationLink(destination: {
                ThemeSelection(selectedItems: $quote.themesSet)
            }, label: {
                Label(labelTitle, systemImage: "chevron.forward.square.fill")
                    //.labelStyle(SelectionLabel())
                    .labelStyle(.titleOnly)
            })
//            Button(action: {
//                withAnimation{
//                    isPresenting.toggle()
//                }
//            }, label: {
//                Label(labelTitle, systemImage: "chevron.forward.square.fill")
//                    .labelStyle(SelectionLabel())
//               
//            })
        }, label: {
            Text("Theme")
        })
        #if os(macOS)
        .popover(isPresented: $isPresenting){
            ThemeSelection(selectedItems: $quote.themesSet)
                .frame(width: 350, height: 400)
        }
        #else
        .sheet(isPresented: $isPresenting){
            ThemeSelection(selectedItems: $quote.themesSet)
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
        
//        let tot = quote.themesArray.count
//        
//        /// Only 1
//        if tot == 1, let topic = quote.themesArray.first {
//            return topic.unwrappedName
//        }
//        if tot == 2 {
//            return "2 Selected"
//        }
//        
//        if  tot > 2 {
//            return "Multiple Selected"
//        }else {
//            return "Select a theme"
//        }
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


