//
//  AddToolBar.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/25/23.
//

import SwiftUI

struct AddToolBarButton: View {
    
    @Environment(\.managedObjectContext) private var viewContext

    @State private var showingPopover = false
    
    var body: some View {
        Button(action: { showingPopover.toggle()}){ Label.addQuote}
        .sheet(isPresented: $showingPopover, onDismiss: onDismiss){
            let newQuote = Quote(context:viewContext)
            ModifyQuote(newQuote, intent: .new)
            //EnterQuoteViewStruct()
                //.frame(height:900)
        }
    }
    
    func onDismiss(){
        viewContext.rollback()
    }
}




//MARK: - Preview
struct AddToolBarButton_Previews: PreviewProvider {
    static var previews: some View {
        AddToolBarButton()
    }
}
