//
//  AddToolBar.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/25/23.
//

import SwiftUI

struct AddToolBarButton: View {
    
    //Environment(TESTING):
    //@Environment(\.managedObjectContext) private var viewContext

    @State private var showingPopover = false
    
    var body: some View {
        Button(action: { showingPopover.toggle()}){ Label.addQuote}
        .sheet(isPresented: $showingPopover){
            EnterQuoteViewStruct()
                //.frame(height:900)
        }
    }
}




//MARK: - Preview
struct AddToolBarButton_Previews: PreviewProvider {
    static var previews: some View {
        AddToolBarButton()
            .previewOn(.Mac)
        
        AddToolBarButton()
            .previewOn(.iPhone)
        
        AddToolBarButton()
            .previewOn(.tv)
    }
}
