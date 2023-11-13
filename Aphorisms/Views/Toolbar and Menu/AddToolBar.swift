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
        Button(action: {
            showingPopover.toggle()
        }){
            //Label.addQuote
            Label("add", systemImage: "plus.circle.fill")//
                .foregroundColor(.accentColor)
        }
        .sheet(isPresented: $showingPopover, onDismiss: onDismiss){
            let newQuote = Quote(context:viewContext)
            ModifyQuote(newQuote, intent: .new)
        }
    }
    
    func onDismiss(){
        viewContext.rollback()
    }
}




//MARK: - Preview
struct AddToolBarButton_Previews: PreviewProvider {
    static var previews: some View {
    
        VStack {
            AddToolBarButton()
                
        }.frame(width: 300, height: 300)
        .toolbar{
                AddToolBarButton()
        }
    }
}
