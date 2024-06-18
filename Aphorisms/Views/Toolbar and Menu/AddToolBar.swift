//
//  AddToolBar.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/25/23.
//

import SwiftUI

struct AddToolBarButton: View {
    
    @Environment(\.modelContext) private var modelContext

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
            let newQuote = Quote(quoteText: "")
            modelContext.insert(newQuote)
            return ModifyQuote(newQuote, intent: .new)
        }
    }
    
    func onDismiss(){
        modelContext.rollback()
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
