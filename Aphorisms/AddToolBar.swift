//
//  AddToolBar.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/25/23.
//

import SwiftUI

struct AddToolBarButton: View {
    
    @State private var showingPopover = false
    
    var body: some View {
        Button(action: { showingPopover.toggle()} ){
            Label("Add Quote", systemImage: "plus")
        }
        .sheet(isPresented: $showingPopover){
            EnterQuoteView()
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
