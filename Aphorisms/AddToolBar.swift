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
        .popover(isPresented: $showingPopover){
                SingleQuoteView()
            #if os(macOS)
                .padding()
                    .frame(width:300)
            #endif
                //.frame(width:300, height: 350)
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
